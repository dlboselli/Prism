import SwiftUI

// MARK: - Icon Size

/// Standard icon sizes aligned with the design system
public enum PDSIconSize {
    case xSmall  // 12pt - inline text, badges
    case small       // 16pt - compact UI, chips
    case medium      // 20pt - standard UI elements
    case large       // 24pt - prominent actions (default)
    case xLarge  // 32pt - featured icons
    case display     // 48pt - empty states, onboarding
    
    public var pointSize: CGFloat {
        switch self {
        case .xSmall: return 12
        case .small: return 16
        case .medium: return 20
        case .large: return 24
        case .xLarge: return 32
        case .display: return 48
        }
    }
    
    /// Recommended font weight for each size
    public var weight: Font.Weight {
        switch self {
        case .xSmall, .small: return .medium
        case .medium, .large: return .regular
        case .xLarge, .display: return .light
        }
    }
}

// MARK: - Icon Variant

/// Color variants for icons
public enum PDSIconVariant {
    case primary              // Standard primary icon color
    case secondary            // Muted secondary color
    case placeholder          // Very muted, for placeholders
    case disabled             // Disabled state
    case accent               // Accent/brand color
    case positive             // Success/positive actions
    case negative             // Error/destructive actions
    case warning              // Warning state
    case primaryOnEmphasis       // On colored backgrounds
    case secondaryOnEmphasis     // Secondary on colored backgrounds
    case primaryOnImage       // On images/videos
    case secondaryOnImage     // Secondary on images/videos
}

// MARK: - Symbol Rendering

/// Symbol rendering modes for SF Symbols
public enum PDSSymbolRenderingMode {
    case monochrome    // Single color (default)
    case hierarchical  // Primary color with opacity layers
    case palette       // Custom multi-color
    case multicolor    // Apple's designed colors
    
    @available(iOS 15.0, *)
    public var swiftUIMode: SymbolRenderingMode {
        switch self {
        case .monochrome: return .monochrome
        case .hierarchical: return .hierarchical
        case .palette: return .palette
        case .multicolor: return .multicolor
        }
    }
}

// MARK: - Symbol Effect Wrapper

/// Wrapper for iOS 17+ symbol effects with fallback
public enum PDSSymbolEffect {
    case none
    case bounce
    case pulse
    case variableColor
    case scale
    @available(iOS 18.0, *)
    case wiggle
    @available(iOS 18.0, *)
    case breathe
    @available(iOS 18.0, *)
    case rotate
}

// MARK: - PDSIcon View

/// A design system wrapper for SF Symbols with full feature support
public struct PDSIcon: View {
    public let systemName: String
    public var size: PDSIconSize = .large
    public var variant: PDSIconVariant = .primary
    public var renderingMode: PDSSymbolRenderingMode = .monochrome
    public var weight: Font.Weight? = nil
    public var variableValue: Double? = nil
    
    // Palette colors (only used when renderingMode == .palette)
    public var paletteColors: [Color]? = nil

    public init(
        systemName: String,
        size: PDSIconSize = .large,
        variant: PDSIconVariant = .primary,
        renderingMode: PDSSymbolRenderingMode = .monochrome,
        weight: Font.Weight? = nil,
        variableValue: Double? = nil,
        paletteColors: [Color]? = nil
    ) {
        self.systemName = systemName
        self.size = size
        self.variant = variant
        self.renderingMode = renderingMode
        self.weight = weight
        self.variableValue = variableValue
        self.paletteColors = paletteColors
    }
    
    public var body: some View {
        iconImage
            .font(.system(size: size.pointSize, weight: weight ?? size.weight))
            .foregroundStyle(foregroundColor)
            .symbolRenderingMode(renderingMode.swiftUIMode)
    }
    
    @ViewBuilder
    private var iconImage: some View {
        if let variableValue = variableValue {
            Image(systemName: systemName, variableValue: variableValue)
        } else {
            Image(systemName: systemName)
        }
    }
    
    private var foregroundColor: Color {
        switch variant {
        case .primary:
            return Colors.iconPrimary
        case .secondary:
            return Colors.iconSecondary
        case .placeholder:
            return Colors.iconPlaceholder
        case .disabled:
            return Colors.iconDisabled
        case .accent:
            return Colors.accent
        case .positive:
            return Colors.positive
        case .negative:
            return Colors.negative
        case .warning:
            return Colors.warning
        case .primaryOnEmphasis:
            return Colors.iconPrimaryOnEmphasis
        case .secondaryOnEmphasis:
            return Colors.iconSecondaryOnEmphasis
        case .primaryOnImage:
            return Colors.iconPrimaryOnImage
        case .secondaryOnImage:
            return Colors.iconSecondaryOnImage
        }
    }
}

// MARK: - Animated Icon View

/// An icon view with built-in animation support for iOS 17+
public struct PDSAnimatedIcon: View {
    public let systemName: String
    public var size: PDSIconSize = .large
    public var variant: PDSIconVariant = .primary
    public var renderingMode: PDSSymbolRenderingMode = .monochrome
    public var weight: Font.Weight? = nil
    public var isActive: Bool = false
    public var activeSymbolName: String? = nil
    public var activeVariant: PDSIconVariant? = nil

    public init(
        systemName: String,
        size: PDSIconSize = .large,
        variant: PDSIconVariant = .primary,
        renderingMode: PDSSymbolRenderingMode = .monochrome,
        weight: Font.Weight? = nil,
        isActive: Bool = false,
        activeSymbolName: String? = nil,
        activeVariant: PDSIconVariant? = nil
    ) {
        self.systemName = systemName
        self.size = size
        self.variant = variant
        self.renderingMode = renderingMode
        self.weight = weight
        self.isActive = isActive
        self.activeSymbolName = activeSymbolName
        self.activeVariant = activeVariant
    }
    
    public var body: some View {
        Group {
            if isActive, let activeName = activeSymbolName {
                PDSIcon(
                    systemName: activeName,
                    size: size,
                    variant: activeVariant ?? variant,
                    renderingMode: renderingMode,
                    weight: weight
                )
            } else {
                PDSIcon(
                    systemName: systemName,
                    size: size,
                    variant: variant,
                    renderingMode: renderingMode,
                    weight: weight
                )
            }
        }
        .contentTransition(.symbolEffect(.replace))
        .symbolEffect(.bounce, value: isActive)
    }
}

// MARK: - Variable Icon View

/// An icon that displays variable values (like volume, signal strength)
public struct PDSVariableIcon: View {
    public let systemName: String
    public var value: Double
    public var size: PDSIconSize = .large
    public var variant: PDSIconVariant = .primary
    public var weight: Font.Weight? = nil
    public var animateChanges: Bool = true

    public init(
        systemName: String,
        value: Double,
        size: PDSIconSize = .large,
        variant: PDSIconVariant = .primary,
        weight: Font.Weight? = nil,
        animateChanges: Bool = true
    ) {
        self.systemName = systemName
        self.value = value
        self.size = size
        self.variant = variant
        self.weight = weight
        self.animateChanges = animateChanges
    }
    
    public var body: some View {
        PDSIcon(
            systemName: systemName,
            size: size,
            variant: variant,
            renderingMode: .hierarchical,
            weight: weight,
            variableValue: value
        )
        .animation(animateChanges ? Motion.moderate : nil, value: value)
    }
}

// MARK: - Tab Icon View

/// Specialized icon for tab bars with selection state
public struct PDSTabIcon: View {
    public let systemName: String
    public let filledSystemName: String
    public var isSelected: Bool
    public var size: PDSIconSize = .large

    public init(
        systemName: String,
        filledSystemName: String,
        isSelected: Bool,
        size: PDSIconSize = .large
    ) {
        self.systemName = systemName
        self.filledSystemName = filledSystemName
        self.isSelected = isSelected
        self.size = size
    }
    
    public var body: some View {
        Image(systemName: isSelected ? filledSystemName : systemName)
            .font(.system(size: size.pointSize, weight: isSelected ? .semibold : .regular))
            .symbolRenderingMode(isSelected ? .hierarchical : .monochrome)
            .foregroundStyle(isSelected ? Colors.tabSelected : Colors.tabUnselected)
            .contentTransition(.symbolEffect(.replace.downUp.byLayer))
            .symbolEffect(.bounce.up, value: isSelected)
    }
}

// MARK: - Convenience Initializers

extension PDSIcon {
    /// Creates an icon with palette colors
    public static func palette(
        _ systemName: String,
        size: PDSIconSize = .large,
        colors: [Color]
    ) -> some View {
        Image(systemName: systemName)
            .font(.system(size: size.pointSize, weight: size.weight))
            .symbolRenderingMode(.palette)
            .foregroundStyle(
                colors.first ?? Colors.iconPrimary,
                colors.count > 1 ? colors[1] : colors.first ?? Colors.iconPrimary,
                colors.count > 2 ? colors[2] : colors.first ?? Colors.iconPrimary
            )
    }
    
    /// Creates a hierarchical icon
    public static func hierarchical(
        _ systemName: String,
        size: PDSIconSize = .large,
        color: Color = Colors.iconPrimary
    ) -> some View {
        Image(systemName: systemName)
            .font(.system(size: size.pointSize, weight: size.weight))
            .symbolRenderingMode(.hierarchical)
            .foregroundStyle(color)
    }
    
    /// Creates a multicolor icon (uses Apple's built-in colors)
    public static func multicolor(
        _ systemName: String,
        size: PDSIconSize = .large
    ) -> some View {
        Image(systemName: systemName)
            .font(.system(size: size.pointSize, weight: size.weight))
            .symbolRenderingMode(.multicolor)
    }
}

// MARK: - View Modifier for Symbol Effects

public struct SymbolEffectModifier: ViewModifier {
    public var effect: PDSSymbolEffect
    public var isActive: Bool

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// Looping effects run only while active, and never with Reduce Motion on
    private var loops: Bool { isActive && !reduceMotion }

    public init(
        effect: PDSSymbolEffect,
        isActive: Bool
    ) {
        self.effect = effect
        self.isActive = isActive
    }
    
    public func body(content: Content) -> some View {
        if #available(iOS 17.0, *) {
            switch effect {
            case .none:
                content
            case .bounce:
                content.symbolEffect(.bounce, value: isActive)
            case .pulse:
                content.symbolEffect(.pulse, options: loops ? .repeating : .nonRepeating)
            case .variableColor:
                content.symbolEffect(.variableColor, options: loops ? .repeating : .nonRepeating)
            case .scale:
                content.symbolEffect(.scale.up, isActive: isActive)
            case .wiggle:
                if #available(iOS 18.0, *) {
                    content.symbolEffect(.wiggle, value: isActive)
                } else {
                    content
                }
            case .breathe:
                if #available(iOS 18.0, *) {
                    content.symbolEffect(.breathe, options: loops ? .repeating : .nonRepeating)
                } else {
                    content
                }
            case .rotate:
                if #available(iOS 18.0, *) {
                    content.symbolEffect(.rotate, value: isActive)
                } else {
                    content
                }
            }
        } else {
            content
        }
    }
}

extension View {
    /// Applies a PDS symbol effect to the view
    public func pdsSymbolEffect(_ effect: PDSSymbolEffect, isActive: Bool = true) -> some View {
        modifier(SymbolEffectModifier(effect: effect, isActive: isActive))
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSIconPreview: View {
    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.xl) {
                // Size Scale
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Size Scale")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    HStack(spacing: Spacing.lg) {
                        VStack(spacing: Spacing.xs) {
                            PDSIcon(systemName: "heart.fill", size: .xSmall)
                            Text("XS 12pt")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xs) {
                            PDSIcon(systemName: "heart.fill", size: .small)
                            Text("S 16pt")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xs) {
                            PDSIcon(systemName: "heart.fill", size: .medium)
                            Text("M 20pt")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xs) {
                            PDSIcon(systemName: "heart.fill", size: .large)
                            Text("L 24pt")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xs) {
                            PDSIcon(systemName: "heart.fill", size: .xLarge)
                            Text("XL 32pt")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xs) {
                            PDSIcon(systemName: "heart.fill", size: .display)
                            Text("Display")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Color Variants
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Color Variants")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: Spacing.md) {
                        VStack(spacing: Spacing.xxs) {
                            PDSIcon(systemName: "star.fill", variant: .primary)
                            Text("Primary")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xxs) {
                            PDSIcon(systemName: "star.fill", variant: .secondary)
                            Text("Secondary")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xxs) {
                            PDSIcon(systemName: "star.fill", variant: .accent)
                            Text("Accent")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xxs) {
                            PDSIcon(systemName: "star.fill", variant: .disabled)
                            Text("Disabled")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xxs) {
                            PDSIcon(systemName: "checkmark.circle.fill", variant: .positive)
                            Text("Positive")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xxs) {
                            PDSIcon(systemName: "xmark.circle.fill", variant: .negative)
                            Text("Negative")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xxs) {
                            PDSIcon(systemName: "exclamationmark.triangle.fill", variant: .warning)
                            Text("Warning")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xxs) {
                            PDSIcon(systemName: "star.fill", variant: .placeholder)
                            Text("Placeholder")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Rendering Modes
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Rendering Modes")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    HStack(spacing: Spacing.xl) {
                        VStack(spacing: Spacing.xs) {
                            PDSIcon(
                                systemName: "cloud.sun.rain.fill",
                                size: .xLarge,
                                renderingMode: .monochrome
                            )
                            Text("Mono")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xs) {
                            PDSIcon(
                                systemName: "cloud.sun.rain.fill",
                                size: .xLarge,
                                renderingMode: .hierarchical
                            )
                            Text("Hierarchical")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xs) {
                            PDSIcon.palette(
                                "cloud.sun.rain.fill",
                                size: .xLarge,
                                colors: [Colors.accent, Colors.warning, Colors.gray600]
                            )
                            Text("Palette")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    
                        VStack(spacing: Spacing.xs) {
                            PDSIcon.multicolor("cloud.sun.rain.fill", size: .xLarge)
                            Text("Multicolor")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Variable Value Icons
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Variable Value")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    HStack(spacing: Spacing.lg) {
                        PDSVariableIcon(systemName: "speaker.wave.3.fill", value: 0.0, size: .xLarge)
                        PDSVariableIcon(systemName: "speaker.wave.3.fill", value: 0.33, size: .xLarge)
                        PDSVariableIcon(systemName: "speaker.wave.3.fill", value: 0.66, size: .xLarge)
                        PDSVariableIcon(systemName: "speaker.wave.3.fill", value: 1.0, size: .xLarge)
                    }
                
                    HStack(spacing: Spacing.lg) {
                        PDSVariableIcon(systemName: "wifi", value: 0.0, size: .xLarge)
                        PDSVariableIcon(systemName: "wifi", value: 0.33, size: .xLarge)
                        PDSVariableIcon(systemName: "wifi", value: 0.66, size: .xLarge)
                        PDSVariableIcon(systemName: "wifi", value: 1.0, size: .xLarge)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // On Image
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("On Image")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    ZStack {
                        RoundedRectangle(cornerRadius: CornerRadius.card)
                            .fill(
                                LinearGradient(
                                    colors: [Colors.gray700, Colors.gray400],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(height: 120)
                    
                        HStack(spacing: Spacing.lg) {
                            VStack(spacing: Spacing.xs) {
                                PDSIcon(systemName: "heart.fill", size: .large, variant: .primaryOnImage)
                                Text("Primary")
                                    .typography(Typography.caption2)
                                    .foregroundColor(Colors.textPrimaryOnImage)
                            }
                        
                            VStack(spacing: Spacing.xs) {
                                PDSIcon(systemName: "heart.fill", size: .large, variant: .secondaryOnImage)
                                Text("Secondary")
                                    .typography(Typography.caption2)
                                    .foregroundColor(Colors.textSecondaryOnImage)
                            }
                        }
                    }
                }
            }
            .padding(Spacing.lg)
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview("Icon Sizes") {
    PDSIconPreview()
}

#Preview("Animated Icons") {
    AnimatedIconsPreview()
}

// Helper view for animated preview
struct AnimatedIconsPreview: View {
    @State private var isActive = false
    @State private var likeCount = 0
    
    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.xl) {
                // Tab-style icons
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Tab Icons")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                    
                    HStack(spacing: Spacing.xl) {
                        PDSTabIcon(
                            systemName: "house",
                            filledSystemName: "house.fill",
                            isSelected: isActive
                        )
                        
                        PDSTabIcon(
                            systemName: "magnifyingglass",
                            filledSystemName: "magnifyingglass",
                            isSelected: !isActive
                        )
                        
                        PDSTabIcon(
                            systemName: "bell",
                            filledSystemName: "bell.fill",
                            isSelected: false
                        )
                    }
                    
                    Button("Toggle Selection") {
                        withAnimation {
                            isActive.toggle()
                        }
                    }
                    .pdsButton(variant: .secondary, size: .small)
                }
                
                Rectangle()
                .fill(Colors.separator)
                .frame(height: 1)
                
                // Animated state icons
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Animated State Icons")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                    
                    HStack(spacing: Spacing.xl) {
                        Button {
                            withAnimation {
                                likeCount += 1
                            }
                        } label: {
                            PDSAnimatedIcon(
                                systemName: "heart",
                                size: .xLarge,
                                variant: .secondary,
                                isActive: likeCount > 0,
                                activeSymbolName: "heart.fill",
                                activeVariant: .negative
                            )
                        }
                        
                        Button {
                            withAnimation {
                                isActive.toggle()
                            }
                        } label: {
                            PDSAnimatedIcon(
                                systemName: "bookmark",
                                size: .xLarge,
                                variant: .secondary,
                                isActive: isActive,
                                activeSymbolName: "bookmark.fill",
                                activeVariant: .accent
                            )
                        }
                    }
                    
                    Text("Tap icons to toggle state")
                        .typography(Typography.caption1)
                        .foregroundColor(Colors.textSecondary)
                }
                
                Rectangle()
                .fill(Colors.separator)
                .frame(height: 1)
                
                // Symbol Effects
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Symbol Effects (iOS 17+)")
                        .typography(PDSTextScale.content.headline)
                        .foregroundColor(Colors.textPrimary)
                    
                    HStack(spacing: Spacing.xl) {
                        VStack(spacing: Spacing.xs) {
                            PDSIcon(systemName: "bell.fill", size: .xLarge)
                                .pdsSymbolEffect(.bounce, isActive: isActive)
                            Text("Bounce")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                        
                        VStack(spacing: Spacing.xs) {
                            PDSIcon(systemName: "heart.fill", size: .xLarge, variant: .negative)
                                .pdsSymbolEffect(.pulse, isActive: isActive)
                            Text("Pulse")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                        
                        VStack(spacing: Spacing.xs) {
                            PDSIcon(systemName: "wifi", size: .xLarge, renderingMode: .hierarchical)
                                .pdsSymbolEffect(.variableColor, isActive: isActive)
                            Text("Variable")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    }
                    
                    Button(isActive ? "Stop Effects" : "Start Effects") {
                        isActive.toggle()
                    }
                    .pdsButton(variant: .secondary, size: .small)
                }
            }
            .padding(Spacing.lg)
        }
        .background(Colors.backgroundSurface)
    }
}

