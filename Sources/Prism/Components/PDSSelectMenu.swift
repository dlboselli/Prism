import SwiftUI

// MARK: - PDSSelectMenu

/// A styled wrapper around native SwiftUI Menu
public struct PDSSelectMenu<Content: View>: View {
    public let label: String?
    public let content: () -> Content
    public let displayValue: String
    public let helpText: String?
    public let errorText: String?
    public let isDisabled: Bool
    
    private var hasError: Bool { errorText != nil }
    
    /// Initialize a select menu (action-based via Menu buttons)
    public init(
        label: String? = nil,
        displayValue: String,
        helpText: String? = nil,
        errorText: String? = nil,
        isDisabled: Bool = false,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.label = label
        self.displayValue = displayValue
        self.helpText = helpText
        self.errorText = errorText
        self.isDisabled = isDisabled
        self.content = content
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xxsPlus) {
            // Label
            if let label = label {
                Text(label)
                    .typography(Typography.body3)
                    .foregroundColor(hasError ? Colors.negative : Colors.textPrimary)
            }
            
            // Native Menu
            Menu {
                content()
            } label: {
                HStack {
                    Text(displayValue)
                        .typography(Typography.body2)
                        .foregroundColor(displayValue.isEmpty ? Colors.textPlaceholder : Colors.textPrimary)
                    
                    Spacer()
                    
                    Image(systemName: "chevron.up.chevron.down")
                        .font(.system(size: IconSize.xSmall, weight: .medium))
                        .foregroundColor(Colors.iconSecondary)
                        .accessibilityHidden(true)
                }
                .padding(.horizontal, Spacing.sm)
                .frame(minHeight: 44)
                .background(Colors.backgroundCard)
                .overlay(
                    RoundedRectangle(cornerRadius: CornerRadius.small)
                        .stroke(hasError ? Colors.negative : Colors.textInputInactiveInnerBorder, lineWidth: 1)
                )
                .clipShape(RoundedRectangle(cornerRadius: CornerRadius.small))
            }
            .disabled(isDisabled)
            
            // Help/Error text
            if let error = errorText {
                HStack(spacing: Spacing.xxs) {
                    Image(systemName: "exclamationmark.circle.fill")
                        .font(.system(size: IconSize.xSmall))
                    Text(error)
                        .typography(Typography.caption1)
                }
                .foregroundColor(Colors.negative)
            } else if let help = helpText {
                Text(help)
                    .typography(Typography.caption1)
                    .foregroundColor(Colors.textSecondary)
            }
        }
        .opacity(isDisabled ? 0.5 : 1)
    }
}


// MARK: - PDSPicker

/// A styled wrapper around native SwiftUI Picker
public struct PDSPicker<SelectionValue: Hashable, Content: View>: View {
    public let label: String?
    @Binding public var selection: SelectionValue
    public let content: () -> Content
    public let style: PickerDisplayStyle
    
    public enum PickerDisplayStyle {
        case menu       // Dropdown menu
        case segmented  // Segmented control
        case wheel      // Wheel picker
        case inline     // Inline list
    }
    
    public init(
        label: String? = nil,
        selection: Binding<SelectionValue>,
        style: PickerDisplayStyle = .menu,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.label = label
        self._selection = selection
        self.style = style
        self.content = content
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xxsPlus) {
            if let label = label {
                Text(label)
                    .typography(Typography.body3)
                    .foregroundColor(Colors.textPrimary)
            }
            
            styledPicker
        }
    }
    
    @ViewBuilder
    private var styledPicker: some View {
        switch style {
        case .menu:
            Picker(label ?? "", selection: $selection) {
                content()
            }
            .pickerStyle(.menu)
            .tint(Colors.accent)
        case .segmented:
            Picker(label ?? "", selection: $selection) {
                content()
            }
            .pickerStyle(.segmented)
            .tint(Colors.accent)
        case .wheel:
            Picker(label ?? "", selection: $selection) {
                content()
            }
            .pickerStyle(.wheel)
            .tint(Colors.accent)
        case .inline:
            Picker(label ?? "", selection: $selection) {
                content()
            }
            .pickerStyle(.inline)
            .tint(Colors.accent)
        }
    }
}

// MARK: - PDSActionSheet

/// Helper to present a styled action sheet for selection
public struct PDSActionSheetSelection<T: Identifiable & Hashable>: ViewModifier {
    public let title: String
    public let options: [T]
    @Binding public var selection: T?
    @Binding public var isPresented: Bool
    public let optionLabel: (T) -> String

    public init(
        title: String,
        options: [T],
        selection: Binding<T?>,
        isPresented: Binding<Bool>,
        optionLabel: @escaping (T) -> String
    ) {
        self.title = title
        self.options = options
        self._selection = selection
        self._isPresented = isPresented
        self.optionLabel = optionLabel
    }
    
    public func body(content: Content) -> some View {
        content
            .confirmationDialog(title, isPresented: $isPresented, titleVisibility: .visible) {
                ForEach(options, id: \.id) { option in
                    Button(optionLabel(option)) {
                        selection = option
                    }
                }
                Button("Cancel", role: .cancel) {}
            }
    }
}

extension View {
    public func pdsActionSheetSelection<T: Identifiable & Hashable>(
        title: String,
        options: [T],
        selection: Binding<T?>,
        isPresented: Binding<Bool>,
        optionLabel: @escaping (T) -> String
    ) -> some View {
        modifier(PDSActionSheetSelection(
            title: title,
            options: options,
            selection: selection,
            isPresented: isPresented,
            optionLabel: optionLabel
        ))
    }
}

// MARK: - PDSMultiSelectList

/// Multi-selection list with square checkboxes
public struct PDSMultiSelectList<T: Identifiable & Hashable>: View where T.ID: Hashable {
    public let options: [T]
    @Binding public var selections: Set<T.ID>
    public let optionLabel: (T) -> String
    public let optionSubtitle: ((T) -> String)?
    
    public init(
        options: [T],
        selections: Binding<Set<T.ID>>,
        optionLabel: @escaping (T) -> String,
        optionSubtitle: ((T) -> String)? = nil
    ) {
        self.options = options
        self._selections = selections
        self.optionLabel = optionLabel
        self.optionSubtitle = optionSubtitle
    }
    
    public var body: some View {
        VStack(spacing: 0) {
            ForEach(options, id: \.id) { option in
                let isSelected = selections.contains(option.id)
                
                Button {
                    if isSelected {
                        selections.remove(option.id)
                    } else {
                        selections.insert(option.id)
                    }
                } label: {
                    HStack(spacing: Spacing.sm) {
                        // Checkbox - square with rounded corners
                        RoundedRectangle(cornerRadius: CornerRadius.xSmall)
                            .fill(isSelected ? Colors.accent : Color.clear)
                            .overlay(
                                RoundedRectangle(cornerRadius: CornerRadius.xSmall)
                                    .stroke(isSelected ? Colors.accent : Colors.iconSecondary, lineWidth: 1.5)
                            )
                            .overlay(
                                Image(systemName: "checkmark")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundColor(.white)
                                    .opacity(isSelected ? 1 : 0)
                            )
                            .frame(width: 20, height: 20)
                        
                        // Label
                        VStack(alignment: .leading, spacing: 0) {
                            Text(optionLabel(option))
                                .typography(Typography.body3)
                                .foregroundColor(Colors.textPrimary)
                            
                            if let subtitle = optionSubtitle?(option) {
                                Text(subtitle)
                                    .typography(Typography.caption2)
                                    .foregroundColor(Colors.textSecondary)
                            }
                        }
                        
                        Spacer()
                    }
                    .padding(.vertical, Spacing.sm)
                }
                .buttonStyle(.plain)
                .accessibilityElement(children: .combine)
                .accessibilityAddTraits(isSelected ? [.isSelected] : [])

                if option.id != options.last?.id {
                    Rectangle()
                        .fill(Colors.separator)
                        .frame(height: 1)
                        .padding(.leading, Spacing.xl)
                }
            }
        }
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSSelectMenuPreview: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Spacing.lg) {
                    // Simple Menu
                    SimpleMenuPreview()
                
                    Rectangle()
                        .fill(Colors.separator)
                        .frame(height: 1)
                
                    // Picker styles
                    PickerPreview()
                
                    Rectangle()
                        .fill(Colors.separator)
                        .frame(height: 1)
                
                    // Multi-select
                    MultiSelectPreview()
                }
                .padding(Spacing.mdPlus)
            }
            .background(Colors.backgroundSurface)
            .navigationTitle("Select Menus")
        }
    }
}

#Preview("PDSSelectMenu") {
    PDSSelectMenuPreview()
}

// Preview helpers
private struct SimpleMenuPreview: View {
    @State private var selected = "Option 1"
    let options = ["Option 1", "Option 2", "Option 3"]
    
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            Text("Native Menu")
                .typography(Typography.headline4Emphasized)
            
            PDSSelectMenu(
                label: "Select an option",
                displayValue: selected
            ) {
                ForEach(options, id: \.self) { option in
                    Button(option) {
                        selected = option
                    }
                }
            }
        }
    }
}

private struct PickerPreview: View {
    @State private var selected = "USA"
    let countries = ["USA", "Canada", "Mexico", "UK"]
    
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.md) {
            Text("Native Picker Styles")
                .typography(Typography.headline4Emphasized)
            
            PDSPicker(label: "Country (Menu)", selection: $selected, style: .menu) {
                ForEach(countries, id: \.self) { country in
                    Text(country).tag(country)
                }
            }
            
            PDSPicker(label: "Country (Segmented)", selection: $selected, style: .segmented) {
                ForEach(countries, id: \.self) { country in
                    Text(country).tag(country)
                }
            }
        }
    }
}

private struct MultiSelectPreview: View {
    struct Tag: Identifiable, Hashable {
        let id: String
        let name: String
    }
    
    @State private var selections: Set<String> = []
    let tags = [
        Tag(id: "1", name: "Design"),
        Tag(id: "2", name: "Development"),
        Tag(id: "3", name: "Marketing"),
        Tag(id: "4", name: "Product"),
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            Text("Multi-Select")
                .typography(Typography.headline4Emphasized)
            
            Text("List with multiple selection")
                .typography(Typography.caption1)
                .foregroundColor(Colors.textSecondary)
            
            PDSMultiSelectList(
                options: tags,
                selections: $selections,
                optionLabel: { $0.name }
            )
            .frame(height: 200)
            
            if !selections.isEmpty {
                Text("Selected: \(tags.filter { selections.contains($0.id) }.map { $0.name }.joined(separator: ", "))")
                    .typography(Typography.body3)
                    .foregroundColor(Colors.textSecondary)
            }
        }
    }
}
