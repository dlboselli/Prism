import SwiftUI

// MARK: - Cell Configuration

/// Configuration for cell appearance and behavior
public struct PDSCellConfiguration {
    public var horizontalPadding: CGFloat = Spacing.cellHorizontal
    public var verticalPadding: CGFloat = Spacing.cellVertical
    public var contentSpacing: CGFloat = Spacing.sm
    public var showDivider: Bool = true
    public var dividerLeadingInset: CGFloat = 16
    public var backgroundColor: Color = Colors.backgroundCardMuted
    public var pressedBackgroundColor: Color = Colors.backgroundSubtle

    public init(
        horizontalPadding: CGFloat = Spacing.cellHorizontal,
        verticalPadding: CGFloat = Spacing.cellVertical,
        contentSpacing: CGFloat = Spacing.sm,
        showDivider: Bool = true,
        dividerLeadingInset: CGFloat = 16,
        backgroundColor: Color = Colors.backgroundCardMuted,
        pressedBackgroundColor: Color = Colors.backgroundSubtle
    ) {
        self.horizontalPadding = horizontalPadding
        self.verticalPadding = verticalPadding
        self.contentSpacing = contentSpacing
        self.showDivider = showDivider
        self.dividerLeadingInset = dividerLeadingInset
        self.backgroundColor = backgroundColor
        self.pressedBackgroundColor = pressedBackgroundColor
    }
    
    public static let `default` = PDSCellConfiguration()
    
    /// Configuration for cells with leading icons
    public static let withIcon = PDSCellConfiguration(dividerLeadingInset: 64)
    
    /// Configuration for cells with avatars
    public static let withAvatar = PDSCellConfiguration(dividerLeadingInset: 72)
}

// MARK: - Cell Button Style

/// Button style for list cells with press state animation
public struct PDSCellButtonStyle: ButtonStyle {
    public var backgroundColor: Color = Colors.backgroundCard
    public var pressedBackgroundColor: Color = Colors.backgroundSubtle

    public init(
        backgroundColor: Color = Colors.backgroundCard,
        pressedBackgroundColor: Color = Colors.backgroundSubtle
    ) {
        self.backgroundColor = backgroundColor
        self.pressedBackgroundColor = pressedBackgroundColor
    }
    
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .background(configuration.isPressed ? pressedBackgroundColor : backgroundColor)
            .animation(Motion.instant, value: configuration.isPressed)
    }
}

// MARK: - Core List Cell

/// PDS List Cell - Composable cell with flexible leading and trailing accessories
///
/// Usage:
/// ```swift
/// // Simple cell
/// PDSCell("Profile")
///
/// // With subtitle
/// PDSCell("Account", subtitle: "john@example.com")
///
/// // With accessories
/// PDSCell("Privacy") {
///     PDSCellChevron()
/// }
///
/// // Full configuration
/// PDSCell("Messages", subtitle: "3 unread") {
///     PDSCellIcon(systemName: "message.fill", color: .blue)
/// } trailing: {
///     PDSCellBadge(count: 3)
/// } action: {
///     navigateToMessages()
/// }
/// ```
public struct PDSCell<LeadingAccessory: View, TrailingAccessory: View>: View {
    public let title: String
    public var subtitle: String? = nil
    public var titleColor: Color = Colors.textPrimary
    public var subtitleColor: Color = Colors.textSecondary
    public var configuration: PDSCellConfiguration = .default
    public let leadingAccessory: LeadingAccessory
    public let trailingAccessory: TrailingAccessory
    public var action: (() -> Void)? = nil
    
    // MARK: - Initializers
    
    public init(
        _ title: String,
        subtitle: String? = nil,
        titleColor: Color = Colors.textPrimary,
        subtitleColor: Color = Colors.textSecondary,
        configuration: PDSCellConfiguration = .default,
        @ViewBuilder leading: () -> LeadingAccessory,
        @ViewBuilder trailing: () -> TrailingAccessory,
        action: (() -> Void)? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.titleColor = titleColor
        self.subtitleColor = subtitleColor
        self.configuration = configuration
        self.leadingAccessory = leading()
        self.trailingAccessory = trailing()
        self.action = action
    }
    
    public var body: some View {
        if let action = action {
            Button(action: action) {
                cellContent
            }
            .buttonStyle(PDSCellButtonStyle(
                backgroundColor: configuration.backgroundColor,
                pressedBackgroundColor: configuration.pressedBackgroundColor
            ))
            .accessibilityLabel(title)
            .accessibilityHint(subtitle ?? "")
        } else {
            cellContent
                .background(configuration.backgroundColor)
        }
    }
    
    private var cellContent: some View {
        HStack(spacing: configuration.contentSpacing) {
            leadingAccessory
            
            VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                Text(title)
                    .typography(Typography.headline4)
                    .foregroundColor(titleColor)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .typography(Typography.caption2)
                        .foregroundColor(subtitleColor)
                }
            }
            
            Spacer(minLength: 0)
            
            trailingAccessory
        }
        .padding(.horizontal, configuration.horizontalPadding)
        .padding(.vertical, configuration.verticalPadding)
        .contentShape(Rectangle())
    }
}

// MARK: - Convenience Initializers

extension PDSCell where LeadingAccessory == EmptyView, TrailingAccessory == EmptyView {
    /// Simple cell with just title
    public init(_ title: String, subtitle: String? = nil, action: (() -> Void)? = nil) {
        self.init(title, subtitle: subtitle, leading: { EmptyView() }, trailing: { EmptyView() }, action: action)
    }
}

extension PDSCell where LeadingAccessory == EmptyView {
    /// Cell with trailing accessory only
    public init(
        _ title: String,
        subtitle: String? = nil,
        @ViewBuilder trailing: () -> TrailingAccessory,
        action: (() -> Void)? = nil
    ) {
        self.init(title, subtitle: subtitle, leading: { EmptyView() }, trailing: trailing, action: action)
    }
}

extension PDSCell where TrailingAccessory == EmptyView {
    /// Cell with leading accessory only
    public init(
        _ title: String,
        subtitle: String? = nil,
        configuration: PDSCellConfiguration = .withIcon,
        @ViewBuilder leading: () -> LeadingAccessory,
        action: (() -> Void)? = nil
    ) {
        self.init(title, subtitle: subtitle, configuration: configuration, leading: leading, trailing: { EmptyView() }, action: action)
    }
}

// MARK: - Cell Accessories

/// Chevron indicator for navigation cells
public struct PDSCellChevron: View {
    public var color: Color = Colors.iconSecondary

    public init(color: Color = Colors.iconSecondary) {
        self.color = color
    }
    
    public var body: some View {
        Image(systemName: "chevron.right")
            .font(.system(size: IconSize.small, weight: .semibold))
            .foregroundColor(color)
    }
}

/// Checkmark indicator for selection cells
public struct PDSCellCheckmark: View {
    public let isSelected: Bool
    public var color: Color = Colors.accent

    public init(
        isSelected: Bool,
        color: Color = Colors.accent
    ) {
        self.isSelected = isSelected
        self.color = color
    }
    
    public var body: some View {
        if isSelected {
            Image(systemName: "checkmark")
                .font(.system(size: IconSize.medium, weight: .semibold))
                .foregroundColor(color)
        }
    }
}

/// Radio button indicator for single-selection cells
public struct PDSCellRadio: View {
    public let isSelected: Bool
    public var selectedColor: Color = Colors.accent
    public var unselectedColor: Color = Colors.iconSecondary

    public init(
        isSelected: Bool,
        selectedColor: Color = Colors.accent,
        unselectedColor: Color = Colors.iconSecondary
    ) {
        self.isSelected = isSelected
        self.selectedColor = selectedColor
        self.unselectedColor = unselectedColor
    }
    
    public var body: some View {
        Circle()
            .strokeBorder(isSelected ? selectedColor : unselectedColor, lineWidth: 2)
            .background(
                Circle()
                    .fill(isSelected ? selectedColor : Color.clear)
                    .padding(Spacing.xxs)
            )
            .frame(width: 22, height: 22)
    }
}

/// Status dot indicator
public struct PDSCellStatusDot: View {
    public let status: PDSStatusType

    public init(status: PDSStatusType) {
        self.status = status
    }
    
    public var body: some View {
        Circle()
            .fill(status.color)
            .frame(width: 8, height: 8)
    }
}

/// Leading icon with background
public struct PDSCellIcon: View {
    public let systemName: String
    public var color: Color = Colors.iconSecondary
    public var backgroundColor: Color = Colors.backgroundSubtle
    public var size: CGFloat = 36
    public var iconSize: CGFloat = 18

    public init(
        systemName: String,
        color: Color = Colors.iconSecondary,
        backgroundColor: Color = Colors.backgroundSubtle,
        size: CGFloat = 36,
        iconSize: CGFloat = 18
    ) {
        self.systemName = systemName
        self.color = color
        self.backgroundColor = backgroundColor
        self.size = size
        self.iconSize = iconSize
    }
    
    public var body: some View {
        Image(systemName: systemName)
            .font(.system(size: iconSize, weight: .medium))
            .foregroundColor(color)
            .frame(width: size, height: size)
            .background(
                RoundedRectangle(cornerRadius: CornerRadius.button)
                    .fill(backgroundColor)
            )
            .accessibilityHidden(true)
    }
}

/// Count badge for cells
public struct PDSCellBadge: View {
    public let count: Int
    public var variant: PDSBadgeVariant = .accent
    public var size: PDSBadgeSize = .small

    public init(
        count: Int,
        variant: PDSBadgeVariant = .accent,
        size: PDSBadgeSize = .small
    ) {
        self.count = count
        self.variant = variant
        self.size = size
    }
    
    public var body: some View {
        PDSBadge("\(count)", variant: variant, size: size)
    }
}

// MARK: - Cell Group

/// Groups cells with card styling
///
/// Usage:
/// ```swift
/// PDSCellGroup {
///     PDSCell("Profile")
///     PDSCell("Account", subtitle: "john@example.com")
///     PDSCell("Settings") { PDSCellChevron() }
/// }
/// ```
public struct PDSCellGroup<Content: View>: View {
    public var cornerRadius: CGFloat = CornerRadius.card
    @ViewBuilder public let content: Content

    public init(
        cornerRadius: CGFloat = CornerRadius.card,
        @ViewBuilder content: () -> Content
    ) {
        self.cornerRadius = cornerRadius
        self.content = content()
    }
    
    public var body: some View {
        VStack(spacing: 0) {
            content
        }
        .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
    }
}

// MARK: - Specialized Cell Types

// MARK: Navigation Cell

/// Navigation cell with chevron
public struct PDSNavigationCell: View {
    public let title: String
    public var subtitle: String? = nil
    public var leadingIcon: String? = nil
    public var leadingIconColor: Color = Colors.iconSecondary
    public var action: () -> Void

    public init(
        title: String,
        subtitle: String? = nil,
        leadingIcon: String? = nil,
        leadingIconColor: Color = Colors.iconSecondary,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.subtitle = subtitle
        self.leadingIcon = leadingIcon
        self.leadingIconColor = leadingIconColor
        self.action = action
    }
    
    public var body: some View {
        if let icon = leadingIcon {
            PDSCell(title, subtitle: subtitle, configuration: .withIcon) {
                PDSCellIcon(systemName: icon, color: leadingIconColor)
            } trailing: {
                PDSCellChevron()
            } action: {
                action()
            }
        } else {
            PDSCell(title, subtitle: subtitle) {
                PDSCellChevron()
            } action: {
                action()
            }
        }
    }
}

// MARK: Toggle Cell

/// Cell with toggle switch
public struct PDSToggleCell: View {
    public let title: String
    public var subtitle: String? = nil
    public var leadingIcon: String? = nil
    public var leadingIconColor: Color = Colors.iconSecondary
    @Binding public var isOn: Bool
    public var isEnabled: Bool = true

    public init(
        title: String,
        subtitle: String? = nil,
        leadingIcon: String? = nil,
        leadingIconColor: Color = Colors.iconSecondary,
        isOn: Binding<Bool>,
        isEnabled: Bool = true
    ) {
        self.title = title
        self.subtitle = subtitle
        self.leadingIcon = leadingIcon
        self.leadingIconColor = leadingIconColor
        self._isOn = isOn
        self.isEnabled = isEnabled
    }
    
    public var body: some View {
        HStack(spacing: Spacing.sm) {
            if let icon = leadingIcon {
                PDSCellIcon(systemName: icon, color: leadingIconColor)
            }
            
            VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                Text(title)
                    .typography(Typography.headline4)
                    .foregroundColor(isEnabled ? Colors.textPrimary : Colors.textDisabled)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .typography(Typography.caption2)
                        .foregroundColor(isEnabled ? Colors.textSecondary : Colors.textDisabled)
                }
            }
            
            Spacer(minLength: 0)
            
            PDSSwitch(isOn: $isOn, isEnabled: isEnabled)
        }
        .padding(.horizontal, Spacing.cellHorizontal)
        .padding(.vertical, Spacing.cellVertical)
        .background(Colors.backgroundCard)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(title)
        .accessibilityValue(isOn ? "On" : "Off")
        .accessibilityHint(subtitle ?? "Double tap to toggle")
    }
}

// MARK: Checkmark Cell

/// Cell with checkmark for multi-selection
public struct PDSCheckmarkCell: View {
    public let title: String
    public var subtitle: String? = nil
    public var leadingIcon: String? = nil
    public var leadingIconColor: Color = Colors.iconSecondary
    @Binding public var isSelected: Bool

    public init(
        title: String,
        subtitle: String? = nil,
        leadingIcon: String? = nil,
        leadingIconColor: Color = Colors.iconSecondary,
        isSelected: Binding<Bool>
    ) {
        self.title = title
        self.subtitle = subtitle
        self.leadingIcon = leadingIcon
        self.leadingIconColor = leadingIconColor
        self._isSelected = isSelected
    }
    
    public var body: some View {
        Button {
            isSelected.toggle()
        } label: {
            HStack(spacing: Spacing.sm) {
                if let icon = leadingIcon {
                    PDSCellIcon(systemName: icon, color: leadingIconColor)
                }
                
                VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                    Text(title)
                        .typography(Typography.headline4)
                        .foregroundColor(Colors.textPrimary)
                    
                    if let subtitle = subtitle {
                        Text(subtitle)
                            .typography(Typography.caption2)
                            .foregroundColor(Colors.textSecondary)
                    }
                }
                
                Spacer(minLength: 0)
                
                PDSCellCheckmark(isSelected: isSelected)
            }
            .padding(.horizontal, Spacing.cellHorizontal)
            .padding(.vertical, Spacing.cellVertical)
            .contentShape(Rectangle())
        }
        .buttonStyle(PDSCellButtonStyle())
        .accessibilityLabel(title)
        .accessibilityValue(isSelected ? "Selected" : "Not selected")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: Radio Cell

/// Cell with radio button for single-selection
public struct PDSRadioCell: View {
    public let title: String
    public var subtitle: String? = nil
    public var leadingIcon: String? = nil
    public var leadingIconColor: Color = Colors.iconSecondary
    public let isSelected: Bool
    public var action: () -> Void

    public init(
        title: String,
        subtitle: String? = nil,
        leadingIcon: String? = nil,
        leadingIconColor: Color = Colors.iconSecondary,
        isSelected: Bool,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.subtitle = subtitle
        self.leadingIcon = leadingIcon
        self.leadingIconColor = leadingIconColor
        self.isSelected = isSelected
        self.action = action
    }
    
    public var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.sm) {
                if let icon = leadingIcon {
                    PDSCellIcon(systemName: icon, color: leadingIconColor)
                }
                
                VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                    Text(title)
                        .typography(Typography.headline4)
                        .foregroundColor(Colors.textPrimary)
                    
                    if let subtitle = subtitle {
                        Text(subtitle)
                            .typography(Typography.caption2)
                            .foregroundColor(Colors.textSecondary)
                    }
                }
                
                Spacer(minLength: 0)
                
                PDSCellRadio(isSelected: isSelected)
            }
            .padding(.horizontal, Spacing.cellHorizontal)
            .padding(.vertical, Spacing.cellVertical)
            .contentShape(Rectangle())
        }
        .buttonStyle(PDSCellButtonStyle())
        .accessibilityLabel(title)
        .accessibilityValue(isSelected ? "Selected" : "Not selected")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

// MARK: Status Cell

/// Status type for PDSStatusCell
public enum PDSStatusType {
    case online
    case away
    case busy
    case offline
    
    public var color: Color {
        switch self {
        case .online: return Colors.positive
        case .away: return Colors.warning
        case .busy: return Colors.negative
        case .offline: return Colors.gray400
        }
    }
    
    public var label: String {
        switch self {
        case .online: return "Online"
        case .away: return "Away"
        case .busy: return "Busy"
        case .offline: return "Offline"
        }
    }
}

/// Cell with status dot indicator
public struct PDSStatusCell: View {
    public let title: String
    public var subtitle: String? = nil
    public var leadingIcon: String? = nil
    public var leadingIconColor: Color = Colors.iconSecondary
    public let status: PDSStatusType
    public var showChevron: Bool = false
    public var action: (() -> Void)? = nil

    public init(
        title: String,
        subtitle: String? = nil,
        leadingIcon: String? = nil,
        leadingIconColor: Color = Colors.iconSecondary,
        status: PDSStatusType,
        showChevron: Bool = false,
        action: (() -> Void)? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.leadingIcon = leadingIcon
        self.leadingIconColor = leadingIconColor
        self.status = status
        self.showChevron = showChevron
        self.action = action
    }
    
    private var displaySubtitle: String {
        subtitle ?? status.label
    }
    
    public var body: some View {
        if let action = action {
            Button(action: action) {
                cellContent
            }
            .buttonStyle(PDSCellButtonStyle())
            .accessibilityLabel(title)
            .accessibilityValue(status.label)
        } else {
            cellContent
                .background(Colors.backgroundCard)
        }
    }
    
    private var cellContent: some View {
        HStack(spacing: Spacing.sm) {
            if let icon = leadingIcon {
                PDSCellIcon(systemName: icon, color: leadingIconColor)
            }
            
            VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                Text(title)
                    .typography(Typography.headline4)
                    .foregroundColor(Colors.textPrimary)
                
                HStack(spacing: Spacing.xxsPlus) {
                    PDSCellStatusDot(status: status)
                    
                    Text(displaySubtitle)
                        .typography(Typography.caption2)
                        .foregroundColor(Colors.textSecondary)
                }
            }
            
            Spacer(minLength: 0)
            
            if showChevron {
                PDSCellChevron()
            }
        }
        .padding(.horizontal, Spacing.cellHorizontal)
        .padding(.vertical, Spacing.cellVertical)
        .contentShape(Rectangle())
    }
}

// MARK: Badge Cell

/// Cell with count badge
public struct PDSBadgeCell: View {
    public let title: String
    public var subtitle: String? = nil
    public var leadingIcon: String? = nil
    public var leadingIconColor: Color = Colors.iconSecondary
    public let count: Int
    public var badgeVariant: PDSBadgeVariant = .accent
    public var showChevron: Bool = false
    public var action: (() -> Void)? = nil

    public init(
        title: String,
        subtitle: String? = nil,
        leadingIcon: String? = nil,
        leadingIconColor: Color = Colors.iconSecondary,
        count: Int,
        badgeVariant: PDSBadgeVariant = .accent,
        showChevron: Bool = false,
        action: (() -> Void)? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.leadingIcon = leadingIcon
        self.leadingIconColor = leadingIconColor
        self.count = count
        self.badgeVariant = badgeVariant
        self.showChevron = showChevron
        self.action = action
    }
    
    public var body: some View {
        if let action = action {
            Button(action: action) {
                cellContent
            }
            .buttonStyle(PDSCellButtonStyle())
            .accessibilityLabel(title)
            .accessibilityValue(count == 1 ? "1 item" : "\(count) items")
        } else {
            cellContent
                .background(Colors.backgroundCard)
        }
    }
    
    private var cellContent: some View {
        HStack(spacing: Spacing.sm) {
            if let icon = leadingIcon {
                PDSCellIcon(systemName: icon, color: leadingIconColor)
            }
            
            VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                Text(title)
                    .typography(Typography.headline4)
                    .foregroundColor(Colors.textPrimary)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .typography(Typography.caption2)
                        .foregroundColor(Colors.textSecondary)
                }
            }
            
            Spacer(minLength: 0)
            
            PDSCellBadge(count: count, variant: badgeVariant)
            
            if showChevron {
                PDSCellChevron()
            }
        }
        .padding(.horizontal, Spacing.cellHorizontal)
        .padding(.vertical, Spacing.cellVertical)
        .contentShape(Rectangle())
    }
}

// MARK: Avatar Cell

/// Cell with avatar for user/contact lists
public struct PDSAvatarCell: View {
    public let title: String
    public var subtitle: String? = nil
    public var avatarURL: URL? = nil
    public var avatarImage: String? = nil
    public var avatarInitials: String? = nil
    public var avatarBadge: PDSAvatarBadgeType? = nil
    public var avatarSize: PDSAvatarSize = .medium
    public var showChevron: Bool = false
    public var action: (() -> Void)? = nil

    public init(
        title: String,
        subtitle: String? = nil,
        avatarURL: URL? = nil,
        avatarImage: String? = nil,
        avatarInitials: String? = nil,
        avatarBadge: PDSAvatarBadgeType? = nil,
        avatarSize: PDSAvatarSize = .medium,
        showChevron: Bool = false,
        action: (() -> Void)? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.avatarURL = avatarURL
        self.avatarImage = avatarImage
        self.avatarInitials = avatarInitials
        self.avatarBadge = avatarBadge
        self.avatarSize = avatarSize
        self.showChevron = showChevron
        self.action = action
    }
    
    public var body: some View {
        if let action = action {
            Button(action: action) {
                cellContent
            }
            .buttonStyle(PDSCellButtonStyle())
            .accessibilityLabel(title)
            .accessibilityHint(subtitle ?? "")
        } else {
            cellContent
                .background(Colors.backgroundCard)
        }
    }
    
    private var cellContent: some View {
        HStack(spacing: Spacing.sm) {
            actorView
            
            VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                Text(title)
                    .typography(Typography.headline4)
                    .foregroundColor(Colors.textPrimary)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .typography(Typography.caption2)
                        .foregroundColor(Colors.textSecondary)
                }
            }
            
            Spacer(minLength: 0)
            
            if showChevron {
                PDSCellChevron()
            }
        }
        .padding(.horizontal, Spacing.cellHorizontal)
        .padding(.vertical, Spacing.cellVertical)
        .contentShape(Rectangle())
    }
    
    @ViewBuilder
    private var actorView: some View {
        if let url = avatarURL {
            PDSAvatar(url: url, size: avatarSize, badge: avatarBadge)
        } else if let image = avatarImage {
            PDSAvatar(image: image, size: avatarSize, badge: avatarBadge)
        } else if let initials = avatarInitials {
            PDSAvatar(initials: initials, size: avatarSize, badge: avatarBadge)
        } else {
            PDSAvatar(size: avatarSize, badge: avatarBadge)
        }
    }
}

// MARK: Detail Cell

/// Cell with right-aligned detail value (iOS Settings style)
public struct PDSDetailCell: View {
    public let title: String
    public let detail: String
    public var leadingIcon: String? = nil
    public var leadingIconColor: Color = Colors.iconSecondary
    public var showChevron: Bool = false
    public var action: (() -> Void)? = nil

    public init(
        title: String,
        detail: String,
        leadingIcon: String? = nil,
        leadingIconColor: Color = Colors.iconSecondary,
        showChevron: Bool = false,
        action: (() -> Void)? = nil
    ) {
        self.title = title
        self.detail = detail
        self.leadingIcon = leadingIcon
        self.leadingIconColor = leadingIconColor
        self.showChevron = showChevron
        self.action = action
    }
    
    public var body: some View {
        if let action = action {
            Button(action: action) {
                cellContent
            }
            .buttonStyle(PDSCellButtonStyle())
            .accessibilityLabel(title)
            .accessibilityValue(detail)
        } else {
            cellContent
                .background(Colors.backgroundCard)
        }
    }
    
    private var cellContent: some View {
        HStack(spacing: Spacing.sm) {
            if let icon = leadingIcon {
                PDSCellIcon(systemName: icon, color: leadingIconColor)
            }
            
            Text(title)
                .typography(Typography.headline4)
                .foregroundColor(Colors.textPrimary)
            
            Spacer(minLength: 0)
            
            Text(detail)
                .typography(Typography.caption2)
                .foregroundColor(Colors.textSecondary)
            
            if showChevron {
                PDSCellChevron()
            }
        }
        .padding(.horizontal, Spacing.cellHorizontal)
        .padding(.vertical, Spacing.cellVertical)
        .contentShape(Rectangle())
    }
}

// MARK: Destructive Cell

/// Cell with red styling for dangerous actions
public struct PDSDestructiveCell: View {
    public let title: String
    public var subtitle: String? = nil
    public var leadingIcon: String? = nil
    public var action: () -> Void

    public init(
        title: String,
        subtitle: String? = nil,
        leadingIcon: String? = nil,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.subtitle = subtitle
        self.leadingIcon = leadingIcon
        self.action = action
    }
    
    public var body: some View {
        Button(action: action) {
            cellContent
        }
        .buttonStyle(PDSCellButtonStyle())
        .accessibilityLabel(title)
        .accessibilityHint(subtitle ?? "")
    }
    
    private var cellContent: some View {
        HStack(spacing: Spacing.sm) {
            if let icon = leadingIcon {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(Colors.negative)
                    .frame(width: 36, height: 36)
                    .background(
                        RoundedRectangle(cornerRadius: CornerRadius.button)
                            .fill(Colors.negative.opacity(0.12))
                    )
            }
            
            VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                Text(title)
                    .typography(Typography.headline4)
                    .foregroundColor(Colors.negative)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .typography(Typography.caption2)
                        .foregroundColor(Colors.textSecondary)
                }
            }
            
            Spacer(minLength: 0)
        }
        .padding(.horizontal, Spacing.cellHorizontal)
        .padding(.vertical, Spacing.cellVertical)
        .contentShape(Rectangle())
    }
}

// MARK: Action Cell

/// Cell with action button on right
public struct PDSActionCell: View {
    public let title: String
    public var subtitle: String? = nil
    public var leadingIcon: String? = nil
    public var leadingIconColor: Color = Colors.iconSecondary
    public let actionTitle: String
    public var actionVariant: PDSButtonVariant = .primary
    public var onAction: () -> Void
    public var onCellTap: (() -> Void)? = nil

    public init(
        title: String,
        subtitle: String? = nil,
        leadingIcon: String? = nil,
        leadingIconColor: Color = Colors.iconSecondary,
        actionTitle: String,
        actionVariant: PDSButtonVariant = .primary,
        onAction: @escaping () -> Void,
        onCellTap: (() -> Void)? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.leadingIcon = leadingIcon
        self.leadingIconColor = leadingIconColor
        self.actionTitle = actionTitle
        self.actionVariant = actionVariant
        self.onAction = onAction
        self.onCellTap = onCellTap
    }
    
    public var body: some View {
        HStack(spacing: Spacing.sm) {
            if let icon = leadingIcon {
                PDSCellIcon(systemName: icon, color: leadingIconColor)
            }
            
            VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                Text(title)
                    .typography(Typography.headline4)
                    .foregroundColor(Colors.textPrimary)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .typography(Typography.caption2)
                        .foregroundColor(Colors.textSecondary)
                }
            }
            
            Spacer(minLength: 0)
            
            Button(actionTitle, action: onAction)
                .pdsButton(variant: actionVariant, size: .small)
        }
        .padding(.horizontal, Spacing.cellHorizontal)
        .padding(.vertical, Spacing.cellVertical)
        .background(Colors.backgroundCard)
        .contentShape(Rectangle())
        .onTapGesture {
            onCellTap?()
        }
    }
}

// MARK: - Swipeable Cell

/// Swipe action configuration
public struct PDSSwipeAction {
    public let title: String
    public let icon: String?
    public let tint: Color
    public let action: () -> Void
    
    public init(title: String, icon: String? = nil, tint: Color = Colors.accent, action: @escaping () -> Void) {
        self.title = title
        self.icon = icon
        self.tint = tint
        self.action = action
    }
}

/// Swipeable cell with reveal actions
public struct PDSSwipeableCell<Content: View>: View {
    public let leadingActions: [PDSSwipeAction]
    public let trailingActions: [PDSSwipeAction]
    @ViewBuilder public let content: () -> Content
    
    public init(
        leadingActions: [PDSSwipeAction] = [],
        trailingActions: [PDSSwipeAction] = [],
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.leadingActions = leadingActions
        self.trailingActions = trailingActions
        self.content = content
    }
    
    public var body: some View {
        content()
            .swipeActions(edge: .leading, allowsFullSwipe: leadingActions.count == 1) {
                ForEach(Array(leadingActions.enumerated()), id: \.offset) { _, action in
                    Button(action: action.action) {
                        if let icon = action.icon {
                            Label(action.title, systemImage: icon)
                        } else {
                            Text(action.title)
                        }
                    }
                    .tint(action.tint)
                }
            }
            .swipeActions(edge: .trailing, allowsFullSwipe: trailingActions.count == 1) {
                ForEach(Array(trailingActions.enumerated()), id: \.offset) { _, action in
                    Button(action: action.action) {
                        if let icon = action.icon {
                            Label(action.title, systemImage: icon)
                        } else {
                            Text(action.title)
                        }
                    }
                    .tint(action.tint)
                }
            }
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSListCellPreview: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.xl) {
                // Basic PDSCell usage
                VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                    Text("Basic Cells")
                        .typography(PDSTextScale.section.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    PDSCellGroup {
                        PDSCell("Profile")
                        PDSCell("Account", subtitle: "john@example.com")
                        PDSCell("Language", subtitle: "English") {
                            PDSCellIcon(systemName: "globe")
                        }
                    }
                }
            
                // Navigation cells
                VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                    Text("Navigation Cells")
                        .typography(PDSTextScale.section.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    PDSCellGroup {
                        PDSNavigationCell(title: "Privacy") { }
                        PDSNavigationCell(title: "Notifications", subtitle: "Push, Email, SMS") { }
                        PDSNavigationCell(
                            title: "Appearance",
                            leadingIcon: "paintbrush",
                            leadingIconColor: Colors.accent
                        ) { }
                    }
                }
            
                // Toggle cells
                VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                    Text("Toggle Cells")
                        .typography(PDSTextScale.section.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    PDSCellGroup {
                        PDSToggleCell(title: "Dark Mode", isOn: .constant(true))
                        PDSToggleCell(title: "Notifications", subtitle: "Receive push notifications", isOn: .constant(false))
                    }
                }
            
                // Status cells
                VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                    Text("Status Cells")
                        .typography(PDSTextScale.section.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    PDSCellGroup {
                        PDSStatusCell(title: "Alex Johnson", status: .online)
                        PDSStatusCell(title: "Sarah Williams", subtitle: "In a meeting", status: .busy)
                        PDSStatusCell(title: "Mike Brown", subtitle: "Back in 30 min", status: .away, showChevron: true)
                        PDSStatusCell(title: "Emily Davis", status: .offline)
                    }
                }
            
                // Checkmark cells
                VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                    Text("Checkmark Cells")
                        .typography(PDSTextScale.section.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    PDSCellGroup {
                        PDSCheckmarkCell(title: "Email notifications", isSelected: .constant(true))
                        PDSCheckmarkCell(title: "Push notifications", subtitle: "Receive alerts on your device", isSelected: .constant(false))
                        PDSCheckmarkCell(title: "SMS notifications", isSelected: .constant(false))
                    }
                }
            
                // Badge cells
                VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                    Text("Badge Cells")
                        .typography(PDSTextScale.section.headline)
                        .foregroundColor(Colors.textPrimary)
                
                    PDSCellGroup {
                        PDSBadgeCell(
                            title: "Messages",
                            leadingIcon: "message.fill",
                            leadingIconColor: Colors.accent,
                            count: 12,
                            showChevron: true
                        )
                        PDSBadgeCell(
                            title: "Notifications",
                            subtitle: "3 unread",
                            leadingIcon: "bell.fill",
                            leadingIconColor: Colors.warning,
                            count: 3
                        )
                    }
                }
            }
            .padding(Spacing.mdPlus)
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview("Cell Components") {
    PDSListCellPreview()
}
