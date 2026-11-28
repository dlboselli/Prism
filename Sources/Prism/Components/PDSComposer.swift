import SwiftUI

// MARK: - PDSTextArea

/// Styled multi-line text input using native TextEditor
public struct PDSTextArea: View {
    public let label: String?
    public let placeholder: String
    @Binding public var text: String
    public let helpText: String?
    public let errorText: String?
    public let maxLength: Int?
    public let minHeight: CGFloat
    
    @FocusState private var isFocused: Bool
    
    private var hasError: Bool { errorText != nil }
    private var characterCount: Int { text.count }
    private var isOverLimit: Bool {
        guard let max = maxLength else { return false }
        return characterCount > max
    }
    
    public init(
        label: String? = nil,
        placeholder: String = "",
        text: Binding<String>,
        helpText: String? = nil,
        errorText: String? = nil,
        maxLength: Int? = nil,
        minHeight: CGFloat = 100
    ) {
        self.label = label
        self.placeholder = placeholder
        self._text = text
        self.helpText = helpText
        self.errorText = errorText
        self.maxLength = maxLength
        self.minHeight = minHeight
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xxsPlus) {
            // Label with character count
            if label != nil || maxLength != nil {
                HStack {
                    if let label = label {
                        Text(label)
                            .typography(Typography.body3)
                            .foregroundColor(hasError || isOverLimit ? Colors.negative : Colors.textPrimary)
                    }
                    
                    Spacer()
                    
                    if let max = maxLength {
                        Text("\(characterCount)/\(max)")
                            .typography(Typography.caption1)
                            .foregroundColor(isOverLimit ? Colors.negative : Colors.textSecondary)
                    }
                }
            }
            
            // Text editor with placeholder
            ZStack(alignment: .topLeading) {
                if text.isEmpty {
                    Text(placeholder)
                        .typography(Typography.body2)
                        .foregroundColor(Colors.textPlaceholder)
                        .padding(.horizontal, Spacing.xxs)
                        .padding(.top, Spacing.xs)
                }
                
                TextEditor(text: $text)
                    .typography(Typography.body2)
                    .foregroundColor(Colors.textPrimary)
                    .focused($isFocused)
                    .scrollContentBackground(.hidden)
                    .frame(minHeight: minHeight)
            }
            .padding(Spacing.xs)
            .background(Colors.backgroundCard)
            .overlay(
                RoundedRectangle(cornerRadius: CornerRadius.small)
                    .stroke(borderColor, lineWidth: isFocused ? 2 : 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: CornerRadius.small))
            
            // Help/Error text
            if let error = errorText {
                Label(error, systemImage: "exclamationmark.circle.fill")
                    .typography(Typography.caption1)
                    .foregroundColor(Colors.negative)
            } else if let help = helpText {
                Text(help)
                    .typography(Typography.caption1)
                    .foregroundColor(Colors.textSecondary)
            }
        }
    }
    
    private var borderColor: Color {
        if hasError || isOverLimit { return Colors.negative }
        if isFocused { return Colors.textInputActiveInnerBorder }
        return Colors.textInputInactiveInnerBorder
    }
}

// MARK: - PDSCommentInput

/// Simple inline comment input
public struct PDSCommentInput: View {
    public let placeholder: String
    @Binding public var text: String
    public let avatarInitials: String?
    public let onSubmit: (() -> Void)?
    
    public init(
        placeholder: String = "Write a comment...",
        text: Binding<String>,
        avatarInitials: String? = nil,
        onSubmit: (() -> Void)? = nil
    ) {
        self.placeholder = placeholder
        self._text = text
        self.avatarInitials = avatarInitials
        self.onSubmit = onSubmit
    }
    
    public var body: some View {
        HStack(alignment: .center, spacing: Spacing.sm) {
            if let initials = avatarInitials {
                PDSAvatar(initials: initials, size: 36)
            }
            
            HStack(spacing: Spacing.xs) {
                TextField(placeholder, text: $text, axis: .vertical)
                    .font(Typography.Fonts.body3)
                    .foregroundColor(Colors.textPrimary)
                    .lineLimit(1...5)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .onSubmit {
                        onSubmit?()
                    }
                
                if !text.isEmpty {
                    Button {
                        onSubmit?()
                    } label: {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.system(size: IconSize.xLarge))
                            .foregroundStyle(.white, Colors.accent)
                    }
                    .accessibilityLabel("Send")
                }
            }
            .padding(.leading, Spacing.sm)
            .padding(.trailing, Spacing.xs)
            .frame(minHeight: 36)
            .background(Colors.textInputBarBackground)
            .clipShape(Capsule())
        }
        .padding(.horizontal, Spacing.xs)
        .padding(.vertical, Spacing.xs)
    }
}

// MARK: - PDSMessageInput

/// Chat-style message input
public struct PDSMessageInput: View {
    @Binding public var text: String
    public let placeholder: String
    public let onSend: () -> Void
    public let leadingActions: [PDSInputAction]
    public let trailingActions: [PDSInputAction]
    
    public struct PDSInputAction: Identifiable {
        public let id = UUID()
        public let icon: String
        public var label: String? = nil
        public let action: () -> Void

        public init(
            icon: String,
            label: String? = nil,
            action: @escaping () -> Void
        ) {
            self.icon = icon
            self.label = label
            self.action = action
        }
    }
    
    public init(
        text: Binding<String>,
        placeholder: String = "Message",
        onSend: @escaping () -> Void,
        leadingActions: [PDSInputAction] = [],
        trailingActions: [PDSInputAction] = []
    ) {
        self._text = text
        self.placeholder = placeholder
        self.onSend = onSend
        self.leadingActions = leadingActions
        self.trailingActions = trailingActions
    }
    
    public var body: some View {
        HStack(alignment: .center, spacing: Spacing.sm) {
            // Leading actions
            ForEach(leadingActions) { action in
                Button(action: action.action) {
                    Image(systemName: action.icon)
                        .font(.system(size: IconSize.xxLarge))
                        .foregroundStyle(.white, Colors.accent)
                }
                .accessibilityLabel(action.label ?? action.icon.split(separator: ".").first.map(String.init) ?? "Action")
            }
            
            // Input field
            HStack(alignment: .center, spacing: Spacing.xs) {
                TextField(placeholder, text: $text, axis: .vertical)
                    .font(Typography.Fonts.body3)
                    .foregroundColor(Colors.textPrimary)
                    .lineLimit(1...5)
                
                // Trailing actions or send
                if text.isEmpty {
                    ForEach(trailingActions) { action in
                        Button(action: action.action) {
                            Image(systemName: action.icon)
                                .font(.system(size: IconSize.large))
                                .foregroundColor(Colors.iconSecondary)
                        }
                        .accessibilityLabel(action.label ?? action.icon.split(separator: ".").first.map(String.init) ?? "Action")
                    }
                } else {
                    Button(action: onSend) {
                        Image(systemName: "arrow.up.circle.fill")
                            .font(.system(size: IconSize.xLarge))
                            .foregroundStyle(.white, Colors.accent)
                    }
                    .accessibilityLabel("Send")
                }
            }
            .padding(.leading, Spacing.sm)
            .padding(.trailing, Spacing.xs)
            .frame(minHeight: 36)
            .background(Colors.textInputBarBackground)
            .clipShape(Capsule())
        }
        .padding(.horizontal, Spacing.xs)
        .padding(.vertical, Spacing.xs)
    }
}

// MARK: - PDSComposeSheet

/// Full-screen compose sheet (use with .sheet modifier)
public struct PDSComposeSheet: View {
    @Binding public var text: String
    @Binding public var isPresented: Bool
    public let title: String
    public let placeholder: String
    public let authorName: String
    public let avatarInitials: String?
    public let submitLabel: String
    public let onSubmit: () -> Void
    
    @FocusState private var isFocused: Bool
    
    public init(
        text: Binding<String>,
        isPresented: Binding<Bool>,
        title: String = "New Post",
        placeholder: String = "What's on your mind?",
        authorName: String,
        avatarInitials: String? = nil,
        submitLabel: String = "Post",
        onSubmit: @escaping () -> Void
    ) {
        self._text = text
        self._isPresented = isPresented
        self.title = title
        self.placeholder = placeholder
        self.authorName = authorName
        self.avatarInitials = avatarInitials
        self.submitLabel = submitLabel
        self.onSubmit = onSubmit
    }
    
    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    // Author
                    HStack(spacing: Spacing.sm) {
                        PDSAvatar(initials: avatarInitials ?? String(authorName.prefix(2)), size: .medium)
                        
                        Text(authorName)
                            .typography(Typography.headline4Emphasized)
                            .foregroundColor(Colors.textPrimary)
                    }
                    
                    // Text input - use TextField with vertical axis for proper placeholder
                    TextField(placeholder, text: $text, axis: .vertical)
                        .font(Typography.Fonts.body1)
                        .lineSpacing(4)
                        .foregroundColor(Colors.textPrimary)
                        .focused($isFocused)
                        .frame(minHeight: 200, alignment: .topLeading)
                }
                .padding(Spacing.md)
            }
            .background(Colors.backgroundSurface)
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(submitLabel) {
                        onSubmit()
                        isPresented = false
                    }
                    .disabled(text.isEmpty)
                }
            }
            .onAppear { isFocused = true }
        }
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSComposerPreview: View {
    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.xl) {
                // Text Area
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("Text Area")
                        .typography(Typography.headline4Emphasized)
                
                    PDSTextArea(
                        label: "Description",
                        placeholder: "Write something...",
                        text: .constant(""),
                        maxLength: 280
                    )
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Comment Input
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("Comment Input")
                        .typography(Typography.headline4Emphasized)
                    Text("Compact inline input with avatar")
                        .typography(Typography.body3)
                        .foregroundColor(Colors.textSecondary)
                
                    PDSCommentInput(
                        text: .constant(""),
                        avatarInitials: "JD"
                    )
                    .background(Colors.backgroundCard)
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Message Input
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("Message Input")
                        .typography(Typography.headline4Emphasized)
                    Text("Chat-style with action buttons")
                        .typography(Typography.body3)
                        .foregroundColor(Colors.textSecondary)
                
                    PDSMessageInput(
                        text: .constant(""),
                        onSend: {},
                        leadingActions: [
                            .init(icon: "plus.circle.fill", action: {})
                        ],
                        trailingActions: [
                            .init(icon: "mic.fill", action: {})
                        ]
                    )
                    .background(Colors.backgroundCard)
                }
            }
            .padding(Spacing.mdPlus)
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview("Composers") {
    PDSComposerPreview()
}
