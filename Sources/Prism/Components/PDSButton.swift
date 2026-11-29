//
//  PDSButton.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  Text and icon-only button styles. Apply them to a SwiftUI Button with
//  the pdsButton and pdsCircularButton modifiers. The full reference,
//  with every variant and the accessibility behavior, is the Button
//  article in the package documentation.
//
//  Usage:
//  ```swift
//  Button("Save") { save() }
//      .pdsButton()
//
//  Button("Delete", role: .destructive) { delete() }
//      .pdsButton(variant: .destructive, size: .large, width: .fullWidth)
//
//  Button("Add Photo") { pick() }
//      .pdsButton(variant: .secondary, icon: "photo")
//  ```
//

import SwiftUI

// MARK: - Button Variant Enum

/// The visual weight and meaning of a button.
///
/// Use one ``primary`` button per view for the main action. Everything
/// else steps down to ``primarySubtle`` or ``secondary``.
public enum PDSButtonVariant {
    /// Filled accent background. The main action in a view.
    case primary
    /// Tinted accent background with accent text. A second action that still relates to the main one.
    case primarySubtle
    /// Neutral gray background. Actions that do not need emphasis.
    case secondary
    /// Filled red background. An action that removes or cannot be undone.
    case destructive
    /// Tinted red background with red text. A destructive action shown beside a stronger one.
    case destructiveSubtle
    /// Filled warning background. An action that needs care but is recoverable.
    case warning
    /// Tinted warning background with warning text.
    case warningSubtle
}

/// The surface a button sits on, which decides its colors.
public enum PDSButtonContext {
    /// A standard surface or card background.
    case surface
    /// A saturated color background, such as an accent card.
    case onEmphasis
    /// A photo or video.
    case onImage
}

/// The height and type size of a button.
public enum PDSButtonSize {
    /// 40 points tall with 17 point text. Standalone and full-width actions.
    case large
    /// 36 points tall with 15 point text. The default.
    case medium
    /// 28 points tall with 13 point text. Inline actions inside rows and cards.
    case small
}

/// How a button takes horizontal space.
public enum PDSButtonWidth {
    /// As wide as its label and padding.
    case flexible
    /// As wide as its container.
    case fullWidth
}

// MARK: - Unified Button Style

/// The button style behind the `pdsButton` modifier.
///
/// Prefer the modifier. It also disables the button when `isEnabled` is
/// false, which this style alone cannot do.
public struct PDSButtonStyle: ButtonStyle {
    public var variant: PDSButtonVariant = .primary
    public var context: PDSButtonContext = .surface
    public var size: PDSButtonSize = .medium
    public var width: PDSButtonWidth = .flexible
    public var icon: String? = nil
    public var iconPosition: PDSButtonIconPosition = .leading
    public var isEnabled: Bool = true

    public init(
        variant: PDSButtonVariant = .primary,
        context: PDSButtonContext = .surface,
        size: PDSButtonSize = .medium,
        width: PDSButtonWidth = .flexible,
        icon: String? = nil,
        iconPosition: PDSButtonIconPosition = .leading,
        isEnabled: Bool = true
    ) {
        self.variant = variant
        self.context = context
        self.size = size
        self.width = width
        self.icon = icon
        self.iconPosition = iconPosition
        self.isEnabled = isEnabled
    }
    
    public func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: Spacing.xs) {
            if let icon = icon, iconPosition == .leading {
                Image(systemName: icon)
                    .font(.system(size: iconSize, weight: .semibold))
                    .accessibilityHidden(true)
            }

            configuration.label
                .typography(typography)

            if let icon = icon, iconPosition == .trailing {
                Image(systemName: icon)
                    .font(.system(size: iconSize, weight: .semibold))
                    .accessibilityHidden(true)
            }
        }
        .foregroundColor(foregroundColor(isPressed: configuration.isPressed))
        .padding(.horizontal, horizontalPadding)
        // A minimum, so the button grows with Dynamic Type instead of clipping
        .frame(minHeight: buttonHeight)
        .frame(maxWidth: width == .fullWidth ? .infinity : nil)
        .background(
            RoundedRectangle(cornerRadius: CornerRadius.button)
                .fill(backgroundColor(isPressed: configuration.isPressed))
        )
        .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
        .animation(Motion.quick, value: configuration.isPressed)
    }
    
    // MARK: - Computed Properties
    
    private var typography: Typography.Style {
        switch size {
        case .large: return Typography.button1
        case .medium: return Typography.button2
        case .small: return Typography.button3
        }
    }
    
    private var iconSize: CGFloat {
        switch size {
        case .large: return 16
        case .medium: return 16
        case .small: return 12
        }
    }
    
    private var horizontalPadding: CGFloat {
        switch size {
        case .large: return 20
        case .medium: return 16
        case .small: return 12
        }
    }
    
    private var buttonHeight: CGFloat {
        switch size {
        case .large: return 40
        case .medium: return 36
        case .small: return 28
        }
    }
    
    private func foregroundColor(isPressed: Bool) -> Color {
        // Use semantic disabled text color for disabled state
        if !isEnabled {
            return Colors.textDisabled
        }
        
        switch (variant, context) {
        // Primary variants
        case (.primary, .surface):
            return Colors.Button.primaryText
        case (.primary, .onEmphasis):
            return Colors.Button.primaryTextOnEmphasis
        case (.primary, .onImage):
            return Colors.Button.primaryTextOnImage
            
        // Primary Subtle variants
        case (.primarySubtle, .surface):
            return Colors.Button.primarySubtleText
        case (.primarySubtle, .onEmphasis):
            return Colors.textPrimaryOnEmphasis
        case (.primarySubtle, .onImage):
            return Colors.textPrimaryOnImage
            
        // Secondary variants
        case (.secondary, .surface):
            return Colors.Button.secondaryText
        case (.secondary, .onEmphasis):
            return Colors.Button.secondaryTextOnEmphasis
        case (.secondary, .onImage):
            return Colors.Button.secondaryTextOnImage
            
        // Destructive
        case (.destructive, _):
            return Colors.Button.destructiveText
            
        // Destructive Secondary
        case (.destructiveSubtle, _):
            return Colors.Button.destructiveSubtleText
            
        // Warning
        case (.warning, _):
            return Colors.Button.warningText
            
        // Warning Secondary
        case (.warningSubtle, _):
            return Colors.Button.warningSubtleText
        }
    }
    
    private func backgroundColor(isPressed: Bool) -> Color {
        if !isEnabled {
            return disabledBackgroundColor
        }
        
        let baseColor: Color
        let pressedColor: Color
        
        switch (variant, context) {
        // Primary variants
        case (.primary, .surface):
            baseColor = Colors.Button.primaryBackground
            pressedColor = Colors.Button.primaryBackgroundPressed
        case (.primary, .onEmphasis):
            baseColor = Colors.Button.primaryBackgroundOnEmphasis
            pressedColor = Colors.Button.primaryBackgroundOnEmphasis.opacity(0.8)
        case (.primary, .onImage):
            baseColor = Colors.Button.primaryOnImage
            pressedColor = Colors.Button.primaryOnImage.opacity(0.8)
            
        // Primary Subtle variants
        case (.primarySubtle, .surface):
            baseColor = Colors.Button.primarySubtleBackground
            pressedColor = Colors.Button.primarySubtleBackground.opacity(0.7)
        case (.primarySubtle, .onEmphasis):
            baseColor = Colors.whiteAlpha20
            pressedColor = Colors.whiteAlpha30
        case (.primarySubtle, .onImage):
            baseColor = Colors.whiteAlpha20
            pressedColor = Colors.whiteAlpha30
            
        // Secondary variants
        case (.secondary, .surface):
            baseColor = Colors.Button.secondaryBackground
            pressedColor = Colors.Button.secondaryBackground.opacity(0.7)
        case (.secondary, .onEmphasis):
            baseColor = Colors.Button.secondaryBackgroundOnEmphasis
            pressedColor = Colors.Button.secondaryBackgroundOnEmphasis.opacity(0.8)
        case (.secondary, .onImage):
            baseColor = Colors.Button.secondaryBackgroundOnImage
            pressedColor = Colors.Button.secondaryBackgroundOnImage.opacity(0.8)
            
        // Destructive
        case (.destructive, _):
            baseColor = Colors.Button.destructiveBackground
            pressedColor = Colors.Button.destructiveBackgroundPressed
            
        // Destructive Secondary
        case (.destructiveSubtle, _):
            baseColor = Colors.Button.destructiveSubtleBackground
            pressedColor = Colors.Button.destructiveSubtleBackground.opacity(0.7)
            
        // Warning
        case (.warning, _):
            baseColor = Colors.Button.warningBackground
            pressedColor = Colors.Button.warningBackgroundPressed
            
        // Warning Secondary
        case (.warningSubtle, _):
            baseColor = Colors.Button.warningSubtleBackground
            pressedColor = Colors.Button.warningSubtleBackground.opacity(0.7)
        }
        
        return isPressed ? pressedColor : baseColor
    }
    
    private var disabledBackgroundColor: Color {
        switch variant {
        case .primary, .primarySubtle, .secondary, .destructiveSubtle, .warningSubtle:
            return Colors.Button.disabledBackground
        case .destructive, .warning:
            return Colors.Button.disabledBackground
        }
    }
}

/// The side of the label a button's icon sits on.
public enum PDSButtonIconPosition {
    /// Before the label.
    case leading
    /// After the label.
    case trailing
}

// MARK: - Icon Only Button Style

/// Icon-only button style (circular)
public struct PDSIconOnlyButtonStyle: ButtonStyle {
    public var variant: PDSButtonVariant = .primary
    public var context: PDSButtonContext = .surface
    public var size: PDSButtonSize = .medium
    public var isEnabled: Bool = true

    public init(
        variant: PDSButtonVariant = .primary,
        context: PDSButtonContext = .surface,
        size: PDSButtonSize = .medium,
        isEnabled: Bool = true
    ) {
        self.variant = variant
        self.context = context
        self.size = size
        self.isEnabled = isEnabled
    }
    
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: iconSize, weight: .semibold))
            .foregroundColor(foregroundColor(isPressed: configuration.isPressed))
            .frame(width: buttonSize, height: buttonSize)
            // A round button floats over content, so it sits on glass tinted with the
            // variant's color. The secondary variant is plain glass.
            .pdsGlass(
                in: Circle(),
                tint: variant == .secondary ? nil : backgroundColor(isPressed: false),
                interactive: isEnabled
            )
    }
    
    private var iconSize: CGFloat {
        switch size {
        case .large: return 16
        case .medium: return 16
        case .small: return 12
        }
    }
    
    private var buttonSize: CGFloat {
        switch size {
        case .large: return 40
        case .medium: return 36
        case .small: return 28
        }
    }
    
    private func foregroundColor(isPressed: Bool) -> Color {
        // Use semantic disabled icon color for disabled state
        if !isEnabled {
            return Colors.iconDisabled
        }
        
        switch (variant, context) {
        case (.primary, .surface):
            return Colors.Button.primaryIcon
        case (.primary, .onEmphasis):
            return Colors.Button.primaryIconOnEmphasis
        case (.primary, .onImage):
            return Colors.Button.primaryIconOnImage
        case (.primarySubtle, .surface):
            return Colors.Button.primarySubtleIcon
        case (.primarySubtle, .onEmphasis), (.primarySubtle, .onImage):
            return Colors.textPrimaryOnEmphasis
        case (.secondary, .surface):
            return Colors.Button.secondaryIcon
        case (.secondary, .onEmphasis):
            return Colors.Button.secondaryIconOnEmphasis
        case (.secondary, .onImage):
            return Colors.Button.secondaryIconOnImage
        case (.destructive, _):
            return Colors.Button.destructiveText
            
        case (.destructiveSubtle, _):
            return Colors.Button.destructiveSubtleText
            
        case (.warning, _):
            return Colors.Button.warningText
            
        case (.warningSubtle, _):
            return Colors.Button.warningSubtleText
        }
    }
    
    private func backgroundColor(isPressed: Bool) -> Color {
        if !isEnabled {
            return disabledBackgroundColor
        }
        
        let baseColor: Color
        let pressedColor: Color
        
        switch (variant, context) {
        case (.primary, .surface):
            baseColor = Colors.Button.primaryBackground
            pressedColor = Colors.Button.primaryBackgroundPressed
        case (.primary, .onEmphasis):
            baseColor = Colors.Button.primaryBackgroundOnEmphasis
            pressedColor = Colors.Button.primaryBackgroundOnEmphasis.opacity(0.8)
        case (.primary, .onImage):
            baseColor = Colors.Button.primaryOnImage
            pressedColor = Colors.Button.primaryOnImage.opacity(0.8)
        case (.primarySubtle, .surface):
            baseColor = Colors.Button.primarySubtleBackground
            pressedColor = Colors.Button.primarySubtleBackground.opacity(0.7)
        case (.primarySubtle, .onEmphasis), (.primarySubtle, .onImage):
            baseColor = Colors.whiteAlpha20
            pressedColor = Colors.whiteAlpha30
        case (.secondary, .surface):
            baseColor = Colors.Button.secondaryBackground
            pressedColor = Colors.Button.secondaryBackground.opacity(0.7)
        case (.secondary, .onEmphasis), (.secondary, .onImage):
            baseColor = Colors.Button.secondaryBackgroundOnImage
            pressedColor = Colors.Button.secondaryBackgroundOnImage.opacity(0.8)
        case (.destructive, _):
            baseColor = Colors.Button.destructiveBackground
            pressedColor = Colors.Button.destructiveBackgroundPressed
        case (.destructiveSubtle, _):
            baseColor = Colors.Button.destructiveSubtleBackground
            pressedColor = Colors.Button.destructiveSubtleBackground.opacity(0.7)
        case (.warning, _):
            baseColor = Colors.Button.warningBackground
            pressedColor = Colors.Button.warningBackgroundPressed
        case (.warningSubtle, _):
            baseColor = Colors.Button.warningSubtleBackground
            pressedColor = Colors.Button.warningSubtleBackground.opacity(0.7)
        }
        
        return isPressed ? pressedColor : baseColor
    }
    
    private var disabledBackgroundColor: Color {
        switch variant {
        case .primary, .primarySubtle, .secondary, .destructiveSubtle, .warningSubtle:
            return Colors.Button.disabledBackground
        case .destructive, .warning:
            return Colors.Button.disabledBackground
        }
    }
}

// MARK: - View Extensions

extension View {
    /// Styles a `Button` as a Prism button.
    ///
    /// ```swift
    /// Button("Save") { save() }
    ///     .pdsButton(variant: .primary, size: .large, width: .fullWidth)
    /// ```
    ///
    /// - Parameters:
    ///   - variant: The visual weight and meaning. Defaults to ``PDSButtonVariant/primary``.
    ///   - context: The surface the button sits on. Defaults to ``PDSButtonContext/surface``.
    ///   - size: The height and type size. Defaults to ``PDSButtonSize/medium``.
    ///   - width: Whether the button hugs its label or fills its container.
    ///   - icon: An SF Symbol name shown beside the label.
    ///   - iconPosition: The side of the label the icon sits on.
    ///   - isEnabled: Pass false to show the disabled colors and stop the
    ///     button from firing. VoiceOver then reads it as dimmed.
    public func pdsButton(
        variant: PDSButtonVariant = .primary,
        context: PDSButtonContext = .surface,
        size: PDSButtonSize = .medium,
        width: PDSButtonWidth = .flexible,
        icon: String? = nil,
        iconPosition: PDSButtonIconPosition = .leading,
        isEnabled: Bool = true
    ) -> some View {
        self.buttonStyle(PDSButtonStyle(
            variant: variant,
            context: context,
            size: size,
            width: width,
            icon: icon,
            iconPosition: iconPosition,
            isEnabled: isEnabled
        ))
        .disabled(!isEnabled)
    }
    
    /// Applies PDS circular icon-only button style (filled background)
    public func pdsCircularButton(
        variant: PDSButtonVariant = .secondary,
        context: PDSButtonContext = .surface,
        size: PDSButtonSize = .medium,
        isEnabled: Bool = true
    ) -> some View {
        self.buttonStyle(PDSIconOnlyButtonStyle(
            variant: variant,
            context: context,
            size: size,
            isEnabled: isEnabled
        ))
        .disabled(!isEnabled)
    }
    
    // MARK: - Convenience Methods
    
    /// Primary button - filled accent background
    public func pdsPrimaryButton(size: PDSButtonSize = .medium, isEnabled: Bool = true) -> some View {
        pdsButton(variant: .primary, size: size, isEnabled: isEnabled)
    }
    
    /// Primary Subtle button - light accent background
    public func pdsPrimarySubtleButton(size: PDSButtonSize = .medium, isEnabled: Bool = true) -> some View {
        pdsButton(variant: .primarySubtle, size: size, isEnabled: isEnabled)
    }
    
    /// Secondary button - gray background
    public func pdsSecondaryButton(size: PDSButtonSize = .medium, isEnabled: Bool = true) -> some View {
        pdsButton(variant: .secondary, size: size, isEnabled: isEnabled)
    }
    
    /// Destructive button - red background
    public func pdsDestructiveButton(size: PDSButtonSize = .medium, isEnabled: Bool = true) -> some View {
        pdsButton(variant: .destructive, size: size, isEnabled: isEnabled)
    }
    
    /// Large button variant
    public func pdsLargeButton(_ variant: PDSButtonVariant = .primary, isEnabled: Bool = true) -> some View {
        pdsButton(variant: variant, size: .large, isEnabled: isEnabled)
    }
    
    /// Small button variant
    public func pdsSmallButton(_ variant: PDSButtonVariant = .primary, isEnabled: Bool = true) -> some View {
        pdsButton(variant: variant, size: .small, isEnabled: isEnabled)
    }

}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSButtonPreview: View {
    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.xl) {
                // Standard Variants
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Standard Variants")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    VStack(spacing: Spacing.sm) {
                        Button("Primary") { }
                            .pdsButton(variant: .primary, width: .fullWidth)
                    
                        Button("Primary Subtle") { }
                            .pdsButton(variant: .primarySubtle, width: .fullWidth)
                    
                        Button("Secondary") { }
                            .pdsButton(variant: .secondary, width: .fullWidth)
                    
                        Button("Destructive") { }
                            .pdsButton(variant: .destructive, width: .fullWidth)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // On Emphasis Context
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("On Emphasis")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    VStack(spacing: Spacing.sm) {
                        Button("Primary on Emphasis") { }
                            .pdsButton(variant: .primary, context: .onEmphasis, width: .fullWidth)
                    
                        Button("Secondary on Emphasis") { }
                            .pdsButton(variant: .secondary, context: .onEmphasis, width: .fullWidth)
                    }
                    .padding(Spacing.md)
                    .background(
                        RoundedRectangle(cornerRadius: CornerRadius.card)
                            .fill(Colors.positive)
                    )
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // On Image Context
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("On Image")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    ZStack {
                        RoundedRectangle(cornerRadius: CornerRadius.card)
                            .fill(
                                LinearGradient(
                                    colors: [Colors.gray700, Colors.gray500],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(height: 160)
                    
                        VStack(spacing: Spacing.sm) {
                            Button("Primary on Image") { }
                                .pdsButton(variant: .primary, context: .onImage)
                        
                            Button("Secondary on Image") { }
                                .pdsButton(variant: .secondary, context: .onImage)
                        }
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Icon + Label
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Icon + Label")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    VStack(spacing: Spacing.sm) {
                        Button("Add Photo") { }
                            .pdsButton(variant: .primary, width: .fullWidth, icon: "photo")
                    
                        Button("Share") { }
                            .pdsButton(variant: .secondary, width: .fullWidth, icon: "square.and.arrow.up", iconPosition: .trailing)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Icon Only
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Icon Only")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    HStack(spacing: Spacing.md) {
                        Button { } label: {
                            Image(systemName: "plus")
                        }
                        .pdsCircularButton(variant: .primary)
                    
                        Button { } label: {
                            Image(systemName: "heart")
                        }
                        .pdsCircularButton(variant: .primarySubtle)
                    
                        Button { } label: {
                            Image(systemName: "ellipsis")
                        }
                        .pdsCircularButton(variant: .secondary)
                    
                        Button { } label: {
                            Image(systemName: "trash")
                        }
                        .pdsCircularButton(variant: .destructive)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Size Variants
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Size Variants")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    VStack(alignment: .leading, spacing: Spacing.sm) {
                        Text("Large")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    
                        Button("Large Button") { }
                            .pdsButton(variant: .primary, size: .large)
                    
                        Text("Medium (Default)")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                            .padding(.top, Spacing.xs)
                    
                        Button("Medium Button") { }
                            .pdsButton(variant: .primary, size: .medium)
                    
                    Text("Small")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                            .padding(.top, Spacing.xs)
                    
                        Button("Small Button") { }
                            .pdsButton(variant: .primary, size: .small)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Width Modes
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Width Modes")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    VStack(alignment: .leading, spacing: Spacing.sm) {
                        Text("Flexible (fits content)")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    
                        Button("Save") { }
                            .pdsButton(variant: .primary, width: .flexible)
                    
                        Text("Full Width")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    
                        Button("Save") { }
                            .pdsButton(variant: .primary, width: .fullWidth)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Disabled State
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Disabled")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    Button("Submit") { }
                        .pdsButton(variant: .primary, width: .fullWidth, isEnabled: false)
                }
            }
            .padding(Spacing.lg)
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview("Button Variants") {
    PDSButtonPreview()
}
