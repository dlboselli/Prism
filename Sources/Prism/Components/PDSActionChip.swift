//
//  PDSActionChip.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  Action chips are pill-shaped buttons used for filters, selections,
//  and contextual actions. They support selected/unselected states,
//  icons, dismissible badges, and author avatars.
//
//  Usage:
//  ```swift
//  // Standard chip
//  Button("Filter") { }
//      .pdsActionChip()
//
//  // Selected state
//  Button("Active") { }
//      .pdsActionChip(isSelected: true)
//
//  // With icon
//  Button("Add") { }
//      .pdsActionChip(icon: "plus")
//
//  // Dismissible badge
//  Button("Tag") { }
//      .pdsActionChipBadge(onDismiss: { })
//
//  // Author chip with avatar
//  Button("John Doe") { }
//      .pdsAuthorChip(avatarInitials: "JD", name: "John Doe")
//  ```
//

import SwiftUI

// MARK: - Action Chip Context

/// Context for action chip appearance
public enum PDSActionChipContext {
    case standard   // Default on surface backgrounds
    case onEmphasis    // On colored backgrounds
    case onImage    // On images/videos
}

// MARK: - Action Chip Styles

/// Standard action chip style - pill-shaped button for filters and selections
public struct PDSActionChipStyle: ButtonStyle {
    public var isSelected: Bool = false
    public var icon: String? = nil
    public var context: PDSActionChipContext = .standard

    public init(
        isSelected: Bool = false,
        icon: String? = nil,
        context: PDSActionChipContext = .standard
    ) {
        self.isSelected = isSelected
        self.icon = icon
        self.context = context
    }
    
    public func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: Spacing.xxsPlus) {
            if let icon = icon {
                Image(systemName: icon)
                    .font(.system(size: IconSize.small, weight: .medium))
            }
            
            configuration.label
                .typography(Typography.button3)
        }
        .foregroundColor(foregroundColor(isPressed: configuration.isPressed))
        .padding(.horizontal, icon != nil ? 14 : 16)
        .padding(.vertical, Spacing.xs)
        .background(
            Capsule()
                .fill(backgroundColor(isPressed: configuration.isPressed))
        )
        .overlay(
            Capsule()
                .stroke(borderColor, lineWidth: 1)
        )
        .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
        .animation(Motion.quick, value: configuration.isPressed)
    }
    
    private var borderColor: Color {
        // Selected chips have no border, unselected chips have border
        if isSelected { return .clear }
        
        switch context {
        case .standard:
            return Colors.borderStrong
        case .onEmphasis:
            return Colors.white.opacity(0.5)
        case .onImage:
            return Colors.white.opacity(0.5)
        }
    }
    
    private func foregroundColor(isPressed: Bool) -> Color {
        if isSelected {
            switch context {
            case .standard:
                // Selected: blue text on light blue (light mode), black text on white (dark mode)
                return Color(light: Colors.textAccent, dark: Colors.gray950)
            case .onEmphasis, .onImage:
                // Selected on color/media: black text on white background
                return Colors.gray950
            }
        }
        
        switch context {
        case .standard:
            return isPressed ? Colors.textPrimary : Colors.textSecondary
            
        case .onEmphasis:
            return isPressed ? Colors.textPrimaryOnEmphasis : Colors.textSecondaryOnEmphasis
            
        case .onImage:
            return isPressed ? Colors.textPrimaryOnImage : Colors.textSecondaryOnImage
        }
    }
    
    private func backgroundColor(isPressed: Bool) -> Color {
        switch context {
        case .standard:
            if isSelected {
                let selectedBg = Color(light: Colors.accentSubtle, dark: Colors.white)
                return isPressed ? selectedBg.opacity(0.7) : selectedBg
            }
            // Unselected: transparent background
            return isPressed ? Colors.backgroundSubtle.opacity(0.5) : .clear
            
        case .onEmphasis:
            if isSelected {
                return isPressed ? Colors.white.opacity(0.85) : Colors.white
            }
            // Unselected: transparent background
            return isPressed ? Colors.white.opacity(0.15) : .clear
            
        case .onImage:
            if isSelected {
                return isPressed ? Colors.white.opacity(0.85) : Colors.white
            }
            // Unselected: transparent background
            return isPressed ? Colors.white.opacity(0.15) : .clear
        }
    }
}

/// Dismissible chip style - includes an X button for removal
public struct PDSDismissibleChipStyle: ButtonStyle {
    public init() {}

    // Light: accent text, Dark: black (for white background)
    private var foregroundColor: Color {
        Color(light: Colors.textAccent, dark: Colors.gray950)
    }
    
    // Light: light blue, Dark: white
    private var bgColor: Color {
        Color(light: Colors.accentSubtle, dark: Colors.white)
    }
    
    public func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: Spacing.xxsPlus) {
            configuration.label
                .typography(Typography.button3)

            Image(systemName: "xmark")
                .font(.system(size: IconSize.xxSmall, weight: .bold))
                .accessibilityHidden(true)
        }
        .foregroundColor(foregroundColor)
        .padding(.leading, Spacing.smPlus)
        .padding(.trailing, Spacing.xsPlus)
        .padding(.vertical, Spacing.xs)
        .background(
            Capsule()
                .fill(configuration.isPressed ? bgColor.opacity(0.7) : bgColor)
        )
        .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
        .animation(Motion.quick, value: configuration.isPressed)
        .accessibilityHint("Removes this item")
    }
}

/// Author chip style - includes avatar with name
public struct PDSAuthorChipStyle: ButtonStyle {
    public var actorURL: URL? = nil
    public var avatarInitials: String? = nil
    public var isSelected: Bool = false

    public init(
        actorURL: URL? = nil,
        avatarInitials: String? = nil,
        isSelected: Bool = false
    ) {
        self.actorURL = actorURL
        self.avatarInitials = avatarInitials
        self.isSelected = isSelected
    }
    
    // Selected text: blue (light mode), black (dark mode for white background)
    private var selectedTextColor: Color {
        Color(light: Colors.textAccent, dark: Colors.gray950)
    }
    
    // Light: light blue, Dark: white
    private var selectedBgColor: Color {
        Color(light: Colors.accentSubtle, dark: Colors.white)
    }
    
    public func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: Spacing.xs) {
            // Avatar
            if let url = actorURL {
                PDSAvatar(url: url, size: .xSmall)
            } else if let initials = avatarInitials {
                PDSAvatar(initials: initials, size: .xSmall)
            } else {
                PDSAvatar(size: .xSmall)
            }
            
            configuration.label
                .typography(Typography.button3)
        }
        .foregroundColor(foregroundColor(isPressed: configuration.isPressed))
        .padding(.leading, Spacing.xxs)
        .padding(.trailing, Spacing.smPlus)
        .padding(.vertical, Spacing.xxs)
        .background(
            Capsule()
                .fill(backgroundColor(isPressed: configuration.isPressed))
        )
        .overlay(
            Capsule()
                .stroke(isSelected ? .clear : Colors.borderStrong, lineWidth: 1)
        )
        .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
        .animation(Motion.quick, value: configuration.isPressed)
    }
    
    private func foregroundColor(isPressed: Bool) -> Color {
        if isSelected {
            return selectedTextColor
        }
        return isPressed ? Colors.textPrimary : Colors.textSecondary
    }
    
    private func backgroundColor(isPressed: Bool) -> Color {
        if isSelected {
            return isPressed ? selectedBgColor.opacity(0.7) : selectedBgColor
        }
        // Unselected: transparent background
        return isPressed ? Colors.backgroundSubtle.opacity(0.5) : .clear
    }
}

/// Emoji chip style - for reaction-style chips with emoji
public struct PDSEmojiChipStyle: ButtonStyle {
    public var count: Int? = nil
    public var isSelected: Bool = false

    public init(
        count: Int? = nil,
        isSelected: Bool = false
    ) {
        self.count = count
        self.isSelected = isSelected
    }
    
    // Light: accent text, Dark: black (for white background)
    private var selectedTextColor: Color {
        Color(light: Colors.textAccent, dark: Colors.gray950)
    }
    
    // Light: light blue, Dark: white
    private var selectedBgColor: Color {
        Color(light: Colors.accentSubtle, dark: Colors.white)
    }
    
    public func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: Spacing.xxs) {
            configuration.label
                .font(.system(size: IconSize.medium))
            
            if let count = count, count > 0 {
                Text("\(count)")
                    .typography(isSelected ? Typography.button3 : Typography.caption1)
                    .foregroundColor(isSelected ? selectedTextColor : Colors.textSecondary)
            }
        }
        .padding(.horizontal, Spacing.xsPlus)
        .padding(.vertical, Spacing.xxsPlus)
        .background(
            Capsule()
                .fill(backgroundColor(isPressed: configuration.isPressed))
        )
        .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
        .animation(Motion.quick, value: configuration.isPressed)
    }
    
    private func backgroundColor(isPressed: Bool) -> Color {
        if isSelected {
            return isPressed ? selectedBgColor.opacity(0.7) : selectedBgColor
        }
        return isPressed ? Colors.backgroundSubtle : Colors.backgroundSubtle
    }
}

// MARK: - View Extensions

extension View {
    /// Applies PDS action chip style
    public func pdsActionChip(
        isSelected: Bool = false,
        icon: String? = nil,
        context: PDSActionChipContext = .standard
    ) -> some View {
        self.buttonStyle(PDSActionChipStyle(isSelected: isSelected, icon: icon, context: context))
    }
    
    /// Applies PDS dismissible chip style
    public func pdsDismissibleChip() -> some View {
        self.buttonStyle(PDSDismissibleChipStyle())
    }
    
    /// Applies PDS emoji chip style
    public func pdsEmojiChip(count: Int? = nil, isSelected: Bool = false) -> some View {
        self.buttonStyle(PDSEmojiChipStyle(count: count, isSelected: isSelected))
    }
    
    /// Applies PDS author chip style with avatar
    public func pdsAuthorChip(
        actorURL: URL? = nil,
        avatarInitials: String? = nil,
        isSelected: Bool = false
    ) -> some View {
        self.buttonStyle(PDSAuthorChipStyle(
            actorURL: actorURL,
            avatarInitials: avatarInitials,
            isSelected: isSelected
        ))
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSActionChipPreview: View {
    var body: some View {
        VStack(spacing: Spacing.xl) {
            // Standard chips
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Text("Action Chips")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: Spacing.xs) {
                        Button("All") { }
                            .pdsActionChip(isSelected: true)
                    
                        Button("Photos") { }
                            .pdsActionChip()
                    
                        Button("Videos") { }
                            .pdsActionChip()
                    
                        Button("Links") { }
                            .pdsActionChip()
                    }
                }
            }
        
            // Chips with icons
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Text("With Icons")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: Spacing.xs) {
                        Button("Filter") { }
                            .pdsActionChip(icon: "slider.horizontal.3")
                    
                        Button("Sort") { }
                            .pdsActionChip(icon: "arrow.up.arrow.down")
                    
                        Button("Date") { }
                            .pdsActionChip(isSelected: true, icon: "calendar")
                    }
                }
            }
        
            // Dismissible chips
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Text("Dismissible")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: Spacing.xs) {
                        Button("San Francisco") { }
                            .pdsDismissibleChip()
                    
                        Button("Photography") { }
                            .pdsDismissibleChip()
                    
                        Button("2024") { }
                            .pdsDismissibleChip()
                    }
                }
            }
        
            // Emoji chips (reactions)
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Text("Emoji / Reactions")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                HStack(spacing: Spacing.xs) {
                    Button("👍") { }
                        .pdsEmojiChip(count: 12, isSelected: true)
                
                    Button("❤️") { }
                        .pdsEmojiChip(count: 5)
                
                    Button("😂") { }
                        .pdsEmojiChip(count: 3)
                
                    Button("😮") { }
                        .pdsEmojiChip()
                }
            }
        
            // Author chips
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Text("Author Chips")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: Spacing.xs) {
                        Button("John Doe") { }
                            .pdsAuthorChip(avatarInitials: "JD", isSelected: true)
                    
                        Button("Jane Smith") { }
                            .pdsAuthorChip(avatarInitials: "JS")
                    
                        Button("Alex Chen") { }
                            .pdsAuthorChip(avatarInitials: "AC")
                    }
                }
            }
        }
        .padding(Spacing.lg)
        .background(Colors.backgroundSurface)
    }
}

#Preview("Action Chip Styles") {
    PDSActionChipPreview()
}
