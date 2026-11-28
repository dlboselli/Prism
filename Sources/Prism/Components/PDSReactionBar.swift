//
//  PDSReactionBar.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  Reaction components for displaying and selecting post reactions:
//  a row of reaction pills, an emoji picker, an icon action row,
//  and reactor avatar stacks.
//
//  Usage:
//  ```swift
//  // Reaction summary bar
//  PDSReactionBar(
//      summary: PDSReactionSummary(reactions: [.like: 12, .love: 5]),
//      commentCount: 8,
//      shareCount: 3,
//      onReactionsTap: { },
//      onCommentsTap: { }
//  )
//
//  // Emoji picker
//  PDSReactionPicker(
//      onSelect: { reaction in },
//      onCustomEmoji: { emoji in }
//  )
//
//  // Post actions: like, comment, share, and save, with counts
//  PDSPostActions(
//      isLiked: false,
//      likeCount: 128,
//      commentCount: 12,
//      shareCount: 3,
//      onLike: { },
//      onComment: { },
//      onShare: { },
//      onSave: { }
//  )
//  ```
//

import SwiftUI

// MARK: - Reaction Type

public enum PDSReactionType: String, CaseIterable {
    case like = "👍"
    case love = "❤️"
    case laugh = "😂"
    case wow = "😮"
    case sad = "😢"
    case celebrate = "🎉"

    public var icon: String {
        return self.rawValue
    }

    public var name: String {
        switch self {
        case .like: return "Like"
        case .love: return "Love"
        case .laugh: return "Laugh"
        case .wow: return "Wow"
        case .sad: return "Sad"
        case .celebrate: return "Celebrate"
        }
    }
}

// MARK: - Reaction Summary

public struct PDSReactionSummary {
    public let reactions: [PDSReactionType: Int]
    public let totalCount: Int
    public let topReactors: [PDSReactorInfo]
    
    public init(reactions: [PDSReactionType: Int], topReactors: [PDSReactorInfo] = []) {
        self.reactions = reactions
        self.totalCount = reactions.values.reduce(0, +)
        self.topReactors = topReactors
    }
    
    public var sortedReactions: [(type: PDSReactionType, count: Int)] {
        reactions
            .filter { $0.value > 0 }
            .sorted { $0.value > $1.value }
            .map { (type: $0.key, count: $0.value) }
    }
    
    public var topThreeReactions: [PDSReactionType] {
        Array(sortedReactions.prefix(3).map { $0.type })
    }
}

public struct PDSReactorInfo {
    public let name: String
    public let url: URL?
    public let initials: String?

    public init(
        name: String,
        url: URL?,
        initials: String?
    ) {
        self.name = name
        self.url = url
        self.initials = initials
    }
}

// MARK: - PDSReactionBar

/// A row of reaction pills, each an emoji with its count, with optional reactor names and reply counts
public struct PDSReactionBar: View {
    public let summary: PDSReactionSummary
    public let commentCount: Int
    public let shareCount: Int
    public let userReaction: PDSReactionType?
    public let onReactionsTap: (() -> Void)?
    public let onCommentsTap: (() -> Void)?
    public let onSharesTap: (() -> Void)?
    
    public init(
        summary: PDSReactionSummary,
        commentCount: Int = 0,
        shareCount: Int = 0,
        userReaction: PDSReactionType? = nil,
        onReactionsTap: (() -> Void)? = nil,
        onCommentsTap: (() -> Void)? = nil,
        onSharesTap: (() -> Void)? = nil
    ) {
        self.summary = summary
        self.commentCount = commentCount
        self.shareCount = shareCount
        self.userReaction = userReaction
        self.onReactionsTap = onReactionsTap
        self.onCommentsTap = onCommentsTap
        self.onSharesTap = onSharesTap
    }
    
    public var body: some View {
        HStack {
            // Reactions summary (left side)
            if summary.totalCount > 0 {
                Button(action: { onReactionsTap?() }) {
                    HStack(spacing: Spacing.xxs) {
                        // Reaction icons
                        reactionIcons

                        // Count or names
                        reactionLabel
                    }
                }
                .buttonStyle(.plain)
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(summary.totalCount == 1 ? "1 reaction" : "\(summary.totalCount) reactions")
            }
            
            Spacer()
            
            // Comments and shares (right side)
            HStack(spacing: Spacing.md) {
                if commentCount > 0 {
                    Button(action: { onCommentsTap?() }) {
                        Text("\(commentCount) \(commentCount == 1 ? "comment" : "comments")")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                            .lineLimit(1)
                    }
                    .buttonStyle(.plain)
                }
                
                if shareCount > 0 {
                    Button(action: { onSharesTap?() }) {
                        Text("\(shareCount) \(shareCount == 1 ? "share" : "shares")")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                            .lineLimit(1)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(.horizontal, Spacing.md)
        .padding(.vertical, Spacing.xsPlus)
    }
    
    private var reactionIcons: some View {
        HStack(spacing: Spacing.xxs) {
            ForEach(Array(summary.sortedReactions.prefix(3)), id: \.type) { reaction in
                let isOwn = reaction.type == userReaction

                HStack(spacing: Spacing.xxs) {
                    Text(reaction.type.icon)
                        .font(.system(size: IconSize.small))

                    Text("\(reaction.count)")
                        .typography(Typography.caption1Emphasized)
                        .foregroundColor(isOwn ? Colors.textAccent : Colors.textSecondary)
                }
                .padding(.horizontal, Spacing.xs)
                .padding(.vertical, Spacing.xxs)
                .fixedSize()
                .background(isOwn ? Colors.accentSubtle : Colors.backgroundSubtle)
                .clipShape(Capsule())
            }
        }
    }

    @ViewBuilder
    private var reactionLabel: some View {
        if !summary.topReactors.isEmpty {
            // Show names
            let names = summary.topReactors.prefix(2).map { $0.name }
            let remaining = summary.totalCount - names.count
            
            if remaining > 0 {
                Text("\(names.joined(separator: ", ")) and \(remaining) \(remaining == 1 ? "other" : "others")")
                    .typography(Typography.caption1)
                    .foregroundColor(Colors.textSecondary)
            } else {
                Text(names.joined(separator: " and "))
                    .typography(Typography.caption1)
                    .foregroundColor(Colors.textSecondary)
            }
        }
    }
}

// MARK: - PDSReactionAvatars

/// Shows who reacted with their avatars
public struct PDSReactionAvatars: View {
    public let reactors: [PDSReactorInfo]
    public let totalCount: Int
    public let maxVisible: Int
    public let borderColor: Color
    public let onTap: (() -> Void)?
    
    public init(
        reactors: [PDSReactorInfo],
        totalCount: Int,
        maxVisible: Int = 3,
        borderColor: Color = Colors.backgroundSurface,
        onTap: (() -> Void)? = nil
    ) {
        self.reactors = reactors
        self.totalCount = totalCount
        self.maxVisible = maxVisible
        self.borderColor = borderColor
        self.onTap = onTap
    }
    
    public var body: some View {
        Button(action: { onTap?() }) {
            HStack(spacing: Spacing.xxs) {
                PDSAvatarStack(
                    urls: reactors.prefix(maxVisible).map { $0.url },
                    size: .xSmall,
                    maxVisible: maxVisible,
                    borderColor: borderColor
                )
                
                if totalCount > maxVisible {
                    Text("+\(totalCount - maxVisible)")
                        .typography(Typography.caption1)
                        .foregroundColor(Colors.textSecondary)
                }
            }
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Emoji Keyboard TextField

/// UITextField that opens emoji keyboard by default
public struct EmojiTextField: UIViewRepresentable {
    @Binding public var text: String
    public var onEmojiSelected: (String) -> Void

    public init(
        text: Binding<String>,
        onEmojiSelected: @escaping (String) -> Void
    ) {
        self._text = text
        self.onEmojiSelected = onEmojiSelected
    }
    
    public func makeUIView(context: Context) -> EmojiUITextField {
        let textField = EmojiUITextField()
        textField.delegate = context.coordinator
        textField.tintColor = .clear
        textField.textColor = .clear
        textField.backgroundColor = .clear
        return textField
    }
    
    public func updateUIView(_ uiView: EmojiUITextField, context: Context) {
        uiView.text = text
    }
    
    public func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    public class Coordinator: NSObject, UITextFieldDelegate {
        public var parent: EmojiTextField
        
        public init(_ parent: EmojiTextField) {
            self.parent = parent
        }
        
        public func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            if !string.isEmpty {
                // Check if it's an emoji
                if string.unicodeScalars.first?.properties.isEmoji == true {
                    parent.onEmojiSelected(string)
                    textField.text = ""
                    textField.resignFirstResponder()
                    return false
                }
            }
            return true
        }
    }
}

/// Custom UITextField that prefers emoji keyboard
public class EmojiUITextField: UITextField {
    public override var textInputMode: UITextInputMode? {
        // Try to find and return the emoji input mode
        for mode in UITextInputMode.activeInputModes {
            if mode.primaryLanguage == "emoji" {
                return mode
            }
        }
        return super.textInputMode
    }
    
    public override var textInputContextIdentifier: String? {
        return "" // Return non-nil to enable keyboard switching
    }
}

// MARK: - PDSReactionPicker

/// Floating reaction picker for long-press selection
public struct PDSReactionPicker: View {
    public let onSelect: (PDSReactionType) -> Void
    public let onCustomEmoji: ((String) -> Void)?
    @State private var hoveredReaction: PDSReactionType?
    @State private var isMoreHovered = false
    @State private var emojiText = ""
    @State private var showEmojiField = false
    
    public init(onSelect: @escaping (PDSReactionType) -> Void, onCustomEmoji: ((String) -> Void)? = nil) {
        self.onSelect = onSelect
        self.onCustomEmoji = onCustomEmoji
    }
    
    public var body: some View {
        HStack(spacing: Spacing.xs) {
            ForEach(PDSReactionType.allCases, id: \.self) { reaction in
                reactionButton(for: reaction)
            }
            
            // More emoji button
            if onCustomEmoji != nil {
                ZStack {
                    // Hidden emoji text field
                    EmojiTextField(text: $emojiText) { emoji in
                        onCustomEmoji?(emoji)
                        showEmojiField = false
                    }
                    .frame(width: 1, height: 1)
                    .opacity(0.01)
                    .id(showEmojiField) // Force recreation to trigger keyboard
                    
                    Button(action: {
                        showEmojiField = true
                        // Trigger the emoji keyboard after a brief delay
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            UIApplication.shared.sendAction(#selector(UIResponder.becomeFirstResponder), to: nil, from: nil, for: nil)
                        }
                    }) {
                        Circle()
                            .fill(Colors.backgroundSubtle)
                            .frame(width: isMoreHovered ? 36 : 28, height: isMoreHovered ? 36 : 28)
                            .overlay(
                                Image(systemName: "plus")
                                    .font(.system(size: isMoreHovered ? 18 : 14, weight: .medium))
                                    .foregroundColor(Colors.iconSecondary)
                            )
                            .scaleEffect(isMoreHovered ? 1.2 : 1.0)
                            .animation(Motion.pop, value: isMoreHovered)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("More reactions")
                    .onHover { isHovered in
                        isMoreHovered = isHovered
                    }
                }
            }
        }
        .padding(.horizontal, Spacing.sm)
        .padding(.vertical, Spacing.xs)
        .background(
            Capsule()
                .fill(Colors.backgroundCard)
                .shadow(color: Colors.shadowMedium, radius: 12, x: 0, y: 4)
        )
    }

    private func reactionButton(for reaction: PDSReactionType) -> some View {
        Button(action: { onSelect(reaction) }) {
            Text(reaction.icon)
                .font(.system(size: hoveredReaction == reaction ? 40 : 28))
                .scaleEffect(hoveredReaction == reaction ? 1.2 : 1.0)
                .animation(Motion.pop, value: hoveredReaction)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(reaction.name)
        .onHover { isHovered in
            hoveredReaction = isHovered ? reaction : nil
        }
    }
}

// MARK: - PDSPostActions

/// An icon action row for a post: like, comment, and share with counts,
/// and an optional save action at the trailing edge.
public struct PDSPostActions: View {
    public let isLiked: Bool
    public let likeCount: Int
    public let commentCount: Int
    public let shareCount: Int
    public let isSaved: Bool
    public let onLike: () -> Void
    public let onComment: () -> Void
    public let onShare: () -> Void
    public let onSave: (() -> Void)?

    public init(
        isLiked: Bool = false,
        likeCount: Int = 0,
        commentCount: Int = 0,
        shareCount: Int = 0,
        isSaved: Bool = false,
        onLike: @escaping () -> Void,
        onComment: @escaping () -> Void,
        onShare: @escaping () -> Void,
        onSave: (() -> Void)? = nil
    ) {
        self.isLiked = isLiked
        self.likeCount = likeCount
        self.commentCount = commentCount
        self.shareCount = shareCount
        self.isSaved = isSaved
        self.onLike = onLike
        self.onComment = onComment
        self.onShare = onShare
        self.onSave = onSave
    }

    public var body: some View {
        HStack(spacing: Spacing.lg) {
            actionButton(
                icon: isLiked ? "heart.fill" : "heart",
                count: likeCount,
                label: "Like",
                isSelected: isLiked,
                action: onLike
            )

            actionButton(
                icon: "bubble",
                count: commentCount,
                label: "Comment",
                action: onComment
            )

            actionButton(
                icon: "square.and.arrow.up",
                count: shareCount,
                label: "Share",
                action: onShare
            )

            Spacer(minLength: 0)

            if let onSave = onSave {
                actionButton(
                    icon: isSaved ? "bookmark.fill" : "bookmark",
                    count: 0,
                    label: "Save",
                    isSelected: isSaved,
                    action: onSave
                )
            }
        }
        .padding(.horizontal, Spacing.cardPadding)
    }

    private func actionButton(
        icon: String,
        count: Int,
        label: String,
        isSelected: Bool = false,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            HStack(spacing: Spacing.xxsPlus) {
                Image(systemName: icon)
                    .font(.system(size: IconSize.cardAction))
                    .foregroundColor(isSelected ? Colors.iconPrimary : Colors.iconSecondary)
                    .contentTransition(.symbolEffect(.replace))

                if count > 0 {
                    Text(Self.abbreviated(count))
                        .typography(Typography.caption1)
                        .foregroundColor(isSelected ? Colors.textPrimary : Colors.textSecondary)
                        .monospacedDigit()
                }
            }
            .frame(minWidth: 28, minHeight: 44, alignment: .leading)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
        .accessibilityValue(count > 0 ? "\(count)" : "")
        .accessibilityAddTraits(isSelected ? [.isSelected] : [])
    }

    private static func abbreviated(_ count: Int) -> String {
        switch count {
        case 1_000_000...: return String(format: "%.1fM", Double(count) / 1_000_000)
        case 10_000...: return String(format: "%.1fK", Double(count) / 1_000)
        default: return "\(count)"
        }
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSReactionBarPreview: View {
    var body: some View {
        VStack(spacing: Spacing.lg) {
            // Reaction bar with counts
            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text("Reaction Bar")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                PDSReactionBar(
                    summary: PDSReactionSummary(
                        reactions: [
                            .like: 45,
                            .love: 23,
                            .laugh: 12
                        ]
                    ),
                    commentCount: 15,
                    shareCount: 3
                )
                .background(Colors.backgroundCard)
                .cornerRadius(CornerRadius.medium)
            }
        
            // Reaction bar with names
            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text("With Reactor Names")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                PDSReactionBar(
                    summary: PDSReactionSummary(
                        reactions: [
                            .love: 3,
                            .like: 2
                        ],
                        topReactors: [
                            PDSReactorInfo(name: "John", url: nil, initials: "JD"),
                            PDSReactorInfo(name: "Jane", url: nil, initials: "JS")
                        ]
                    ),
                    commentCount: 5
                )
                .background(Colors.backgroundCard)
                .cornerRadius(CornerRadius.medium)
            }
        
            // Post actions
            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text("Post Actions")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                PDSPostActions(
                    likeCount: 128,
                    commentCount: 12,
                    shareCount: 3,
                    onLike: {},
                    onComment: {},
                    onShare: {},
                    onSave: {}
                )
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                PDSPostActions(
                    isLiked: true,
                    likeCount: 12_900,
                    commentCount: 340,
                    isSaved: true,
                    onLike: {},
                    onComment: {},
                    onShare: {},
                    onSave: {}
                )
            }
        
            // Reaction picker
            VStack(alignment: .leading, spacing: Spacing.xs) {
                Text("Reaction Picker")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                PDSReactionPicker { reaction in
                    print("Selected: \(reaction.name)")
                }
            }
        }
        .padding()
        .background(Colors.backgroundSurface)
    }
}

#Preview("PDSReactionBar") {
    PDSReactionBarPreview()
}

