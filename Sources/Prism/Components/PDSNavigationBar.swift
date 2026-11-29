import SwiftUI

// MARK: - Badge Configuration

/// Badge configuration for navigation actions
public enum PDSTabBadge {
    case dot                    // Simple notification dot
    case count(Int)             // Numeric badge
    case text(String)           // Text badge (e.g., "NEW")
    
    public var displayText: String? {
        switch self {
        case .dot: return nil
        case .count(let value): return value > 99 ? "99+" : "\(value)"
        case .text(let text): return text
        }
    }
}

// MARK: - Navigation Bar Style

/// Visual style variants for the navigation bar
public enum PDSNavigationBarStyle {
    case standard       // Buttons sit on Liquid Glass
    case transparent    // Bare icons with no glass behind them
    case large          // Large title style, with glass buttons
}

// MARK: - Glass Grouping

/// How a ``NavBarIconButton`` draws its glass. A navigation bar sets this for its buttons.
enum PDSNavBarGlass {
    /// No glass behind the icon.
    case none
    /// One glass circle for this button.
    case single
    /// One glass capsule shared with the other buttons that carry the same id.
    case group(id: String, namespace: Namespace.ID)
}

private struct PDSNavBarGlassKey: EnvironmentKey {
    static let defaultValue: PDSNavBarGlass = .single
}

extension EnvironmentValues {
    var pdsNavBarGlass: PDSNavBarGlass {
        get { self[PDSNavBarGlassKey.self] }
        set { self[PDSNavBarGlassKey.self] = newValue }
    }
}

private struct PDSNavBarGlassModifier: ViewModifier {
    let glass: PDSNavBarGlass

    func body(content: Content) -> some View {
        switch glass {
        case .none:
            content
        case .single:
            content.pdsGlass(in: Capsule(), interactive: true)
        case .group(let id, let namespace):
            // The union draws one shape over the combined frame of the group, so the
            // shape has to be a capsule. A circle would sit in the middle of the group.
            content
                .pdsGlass(in: Capsule(), interactive: true)
                .glassEffectUnion(id: id, namespace: namespace)
        }
    }
}

// MARK: - Navigation Bar Context

/// Context for navigation bar colors
public enum PDSNavigationBarContext {
    case surface        // Standard surface background
    case onImage        // Over images/video content
    case onEmphasis        // Over colored backgrounds
}

// MARK: - Navigation Action

/// Represents a navigation bar action button
public struct PDSNavigationAction: Identifiable {
    public let id: String
    public let icon: String
    public var badge: PDSTabBadge? = nil
    public var accessibilityLabel: String
    public var action: () -> Void
    
    public init(
        id: String = UUID().uuidString,
        icon: String,
        badge: PDSTabBadge? = nil,
        accessibilityLabel: String? = nil,
        action: @escaping () -> Void
    ) {
        self.id = id
        self.icon = icon
        self.badge = badge
        self.accessibilityLabel = accessibilityLabel ?? icon
        self.action = action
    }
}

// MARK: - Navigation Bar

/// PDS Navigation Bar with full SF Symbol support.
///
/// The bar has no background of its own. Its leading and trailing buttons float on
/// Liquid Glass, grouped into one capsule per side, and content can scroll beneath it.
public struct PDSNavigationBar<TitleContent: View, LeadingContent: View, TrailingContent: View>: View {
    public var style: PDSNavigationBarStyle = .standard
    public var context: PDSNavigationBarContext = .surface

    @Namespace private var glassNamespace
    
    @ViewBuilder public var title: () -> TitleContent
    @ViewBuilder public var leading: () -> LeadingContent
    @ViewBuilder public var trailing: () -> TrailingContent

    public init(
        style: PDSNavigationBarStyle = .standard,
        context: PDSNavigationBarContext = .surface,
        @ViewBuilder title: @escaping () -> TitleContent,
        @ViewBuilder leading: @escaping () -> LeadingContent,
        @ViewBuilder trailing: @escaping () -> TrailingContent
    ) {
        self.style = style
        self.context = context
        self.title = title
        self.leading = leading
        self.trailing = trailing
    }
    
    public var body: some View {
        GlassEffectContainer(spacing: Spacing.xs) {
            HStack(spacing: Spacing.xs) {
                // Leading content
                HStack(spacing: 0) {
                    leading()
                }
                .environment(\.pdsNavBarGlass, glass(for: "leading"))
                .frame(minWidth: 44, alignment: .leading)

                Spacer()

                // Title
                title()
                    .foregroundStyle(titleColor)

                Spacer()

                // Trailing content
                HStack(spacing: 0) {
                    trailing()
                }
                .environment(\.pdsNavBarGlass, glass(for: "trailing"))
                .frame(minWidth: 44, alignment: .trailing)
            }
            .frame(height: style == .large ? 96 : 44)
            .padding(.horizontal, Spacing.md)
        }
    }

    private func glass(for side: String) -> PDSNavBarGlass {
        style == .transparent ? .none : .group(id: side, namespace: glassNamespace)
    }

    private var titleColor: Color {
        switch context {
        case .surface:
            return Colors.textPrimary
        case .onImage:
            return Colors.textPrimaryOnImage
        case .onEmphasis:
            return Colors.textPrimaryOnEmphasis
        }
    }
}

// MARK: - Simple Navigation Bar

/// Simplified navigation bar with string title
public struct PDSSimpleNavigationBar: View {
    public let title: String
    public var subtitle: String? = nil
    public var style: PDSNavigationBarStyle = .standard
    public var context: PDSNavigationBarContext = .surface
    public var showBackButton: Bool = true
    public var leadingActions: [PDSNavigationAction] = []
    public var trailingActions: [PDSNavigationAction] = []
    public var onBack: (() -> Void)? = nil

    public init(
        title: String,
        subtitle: String? = nil,
        style: PDSNavigationBarStyle = .standard,
        context: PDSNavigationBarContext = .surface,
        showBackButton: Bool = true,
        leadingActions: [PDSNavigationAction] = [],
        trailingActions: [PDSNavigationAction] = [],
        onBack: (() -> Void)? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.style = style
        self.context = context
        self.showBackButton = showBackButton
        self.leadingActions = leadingActions
        self.trailingActions = trailingActions
        self.onBack = onBack
    }
    
    public var body: some View {
        PDSNavigationBar(
            style: style,
            context: context,
            title: {
                VStack(spacing: Spacing.xxxs) {
                    Text(title)
                        .typography(style == .large ? Typography.headline2 : Typography.headline4Emphasized)
                        .lineLimit(1)
                    
                    if let subtitle = subtitle {
                        Text(subtitle)
                            .typography(Typography.caption1)
                            .foregroundStyle(subtitleColor)
                            .lineLimit(1)
                    }
                }
            },
            leading: {
                if showBackButton {
                    NavBarIconButton(
                        icon: "chevron.left",
                        context: context,
                        accessibilityLabel: "Back",
                        action: { onBack?() }
                    )
                }
                
                ForEach(leadingActions) { action in
                    NavBarIconButton(
                        icon: action.icon,
                        badge: action.badge,
                        context: context,
                        accessibilityLabel: action.accessibilityLabel,
                        action: action.action
                    )
                }
            },
            trailing: {
                ForEach(trailingActions) { action in
                    NavBarIconButton(
                        icon: action.icon,
                        badge: action.badge,
                        context: context,
                        accessibilityLabel: action.accessibilityLabel,
                        action: action.action
                    )
                }
            }
        )
    }
    
    private var subtitleColor: Color {
        switch context {
        case .surface:
            return Colors.textSecondary
        case .onImage:
            return Colors.textSecondaryOnImage
        case .onEmphasis:
            return Colors.textSecondaryOnEmphasis
        }
    }
}

// MARK: - Navigation Bar Icon Button

/// Icon button optimized for navigation bar use
public struct NavBarIconButton: View {
    public let icon: String
    public var badge: PDSTabBadge? = nil
    public var context: PDSNavigationBarContext = .surface
    public var accessibilityLabel: String
    public var action: () -> Void

    public init(
        icon: String,
        badge: PDSTabBadge? = nil,
        context: PDSNavigationBarContext = .surface,
        accessibilityLabel: String,
        action: @escaping () -> Void
    ) {
        self.icon = icon
        self.badge = badge
        self.context = context
        self.accessibilityLabel = accessibilityLabel
        self.action = action
    }
    
    @State private var animationTrigger = false
    @Environment(\.pdsNavBarGlass) private var glass

    public var body: some View {
        Button {
            animationTrigger.toggle()
            action()
        } label: {
            Image(systemName: icon)
                .font(.system(size: IconSize.large, weight: .medium))
                .foregroundStyle(iconColor)
                .symbolEffect(.bounce, value: animationTrigger)
                .frame(width: 44, height: 44)
                .contentShape(Circle())
                // The badge is part of the content the glass sits behind. Added after the
                // glass, a grouped button's badge ends up blurred under its neighbor's glass.
                .overlay(alignment: .topTrailing) {
                    if let badge = badge {
                        badgeView(for: badge)
                            .offset(badgeOffset(for: badge))
                    }
                }
                .modifier(PDSNavBarGlassModifier(glass: glass))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityLabel)
    }
    
    private var iconColor: Color {
        switch context {
        case .surface:
            return Colors.iconPrimary
        case .onImage:
            return Colors.iconPrimaryOnImage
        case .onEmphasis:
            return Colors.iconPrimaryOnEmphasis
        }
    }
    
    /// Moves a badge from the corner of the 44 point frame onto the corner of the symbol,
    /// so it stays inside the glass, including at the rounded end of a group.
    private func badgeOffset(for badge: PDSTabBadge) -> CGSize {
        switch badge {
        case .dot: return CGSize(width: -8, height: 8)
        default: return CGSize(width: -3, height: 4)
        }
    }

    @ViewBuilder
    private func badgeView(for badge: PDSTabBadge) -> some View {
        switch badge {
        case .dot:
            Circle()
                .fill(Colors.negative)
                .frame(width: 8, height: 8)
        case .count(let value) where value > 0:
            Text(badge.displayText ?? "")
                .font(.system(size: IconSize.xxSmall, weight: .bold))
                .foregroundColor(.white)
                .padding(.horizontal, Spacing.xxs)
                .padding(.vertical, Spacing.xxxs)
                .background(
                    Capsule()
                        .fill(Colors.negative)
                )
                .fixedSize()
        default:
            EmptyView()
        }
    }
}

// MARK: - Search Navigation Bar

/// Navigation bar with integrated search field
public struct PDSSearchNavigationBar: View {
    @Binding public var searchText: String
    public var placeholder: String = "Search"
    public var context: PDSNavigationBarContext = .surface
    public var showCancelButton: Bool = true
    public var leadingActions: [PDSNavigationAction] = []
    public var trailingActions: [PDSNavigationAction] = []
    public var onCancel: (() -> Void)? = nil
    public var onSubmit: (() -> Void)? = nil
    
    @FocusState private var isSearchFocused: Bool

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    public init(
        searchText: Binding<String>,
        placeholder: String = "Search",
        context: PDSNavigationBarContext = .surface,
        showCancelButton: Bool = true,
        leadingActions: [PDSNavigationAction] = [],
        trailingActions: [PDSNavigationAction] = [],
        onCancel: (() -> Void)? = nil,
        onSubmit: (() -> Void)? = nil
    ) {
        self._searchText = searchText
        self.placeholder = placeholder
        self.context = context
        self.showCancelButton = showCancelButton
        self.leadingActions = leadingActions
        self.trailingActions = trailingActions
        self.onCancel = onCancel
        self.onSubmit = onSubmit
    }
    
    public var body: some View {
        GlassEffectContainer(spacing: Spacing.xs) {
            HStack(spacing: Spacing.xs) {
                // Leading actions
                ForEach(leadingActions) { action in
                    NavBarIconButton(
                        icon: action.icon,
                        badge: action.badge,
                        context: context,
                        accessibilityLabel: action.accessibilityLabel,
                        action: action.action
                    )
                }
                
                // Search field
                HStack(spacing: Spacing.xs) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: IconSize.medium, weight: .medium))
                        .foregroundStyle(Colors.iconSecondary)
                    
                    TextField(placeholder, text: $searchText)
                        .typography(Typography.body2)
                        .foregroundStyle(Colors.textPrimary)
                        .focused($isSearchFocused)
                        .submitLabel(.search)
                        .onSubmit {
                            onSubmit?()
                        }
                    
                    if !searchText.isEmpty {
                        Button {
                            searchText = ""
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .font(.system(size: IconSize.medium))
                                .foregroundStyle(Colors.iconSecondary)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, Spacing.sm)
                .frame(height: 44)
                .pdsGlass(in: Capsule(), interactive: true)

                // Trailing actions or Cancel
                if showCancelButton && isSearchFocused {
                    Button("Cancel") {
                        isSearchFocused = false
                        searchText = ""
                        onCancel?()
                    }
                    .typography(Typography.button2)
                    .foregroundStyle(Colors.textAccent)
                    .transition(reduceMotion ? .opacity : .move(edge: .trailing).combined(with: .opacity))
                } else {
                    ForEach(trailingActions) { action in
                        NavBarIconButton(
                            icon: action.icon,
                            badge: action.badge,
                            context: context,
                            accessibilityLabel: action.accessibilityLabel,
                            action: action.action
                        )
                    }
                }
            }
            .padding(.horizontal, Spacing.md)
            .frame(height: 52)
            .animation(Motion.standard, value: isSearchFocused)
        }
    }
}

// MARK: - Profile Navigation Bar

/// Navigation bar with profile avatar and title
public struct PDSProfileNavigationBar: View {
    public let title: String
    public var subtitle: String? = nil
    public var avatarImage: Image? = nil
    public var showBackButton: Bool = true
    public var trailingActions: [PDSNavigationAction] = []
    public var onBack: (() -> Void)? = nil
    public var onAvatarTap: (() -> Void)? = nil

    public init(
        title: String,
        subtitle: String? = nil,
        avatarImage: Image? = nil,
        showBackButton: Bool = true,
        trailingActions: [PDSNavigationAction] = [],
        onBack: (() -> Void)? = nil,
        onAvatarTap: (() -> Void)? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.avatarImage = avatarImage
        self.showBackButton = showBackButton
        self.trailingActions = trailingActions
        self.onBack = onBack
        self.onAvatarTap = onAvatarTap
    }
    
    public var body: some View {
        PDSNavigationBar(
            style: .standard,
            context: .surface,
            title: {
                Button {
                    onAvatarTap?()
                } label: {
                    HStack(spacing: Spacing.sm) {
                        // Avatar
                        Group {
                            if let image = avatarImage {
                                image
                                    .resizable()
                                    .scaledToFill()
                            } else {
                                Image(systemName: "person.circle.fill")
                                    .resizable()
                                    .foregroundStyle(Colors.iconSecondary)
                            }
                        }
                        .frame(width: 32, height: 32)
                        .clipShape(Circle())
                        
                        VStack(alignment: .leading, spacing: 0) {
                            Text(title)
                                .typography(PDSTextScale.content.headline)
                                .foregroundStyle(Colors.textPrimary)
                            
                            if let subtitle = subtitle {
                                Text(subtitle)
                                    .typography(Typography.caption2)
                                    .foregroundStyle(Colors.textSecondary)
                            }
                        }
                        
                        Image(systemName: "chevron.down")
                            .font(.system(size: IconSize.xSmall, weight: .semibold))
                            .foregroundStyle(Colors.iconSecondary)
                    }
                }
                .buttonStyle(.plain)
            },
            leading: {
                if showBackButton {
                    NavBarIconButton(
                        icon: "chevron.left",
                        accessibilityLabel: "Back",
                        action: { onBack?() }
                    )
                }
            },
            trailing: {
                ForEach(trailingActions) { action in
                    NavBarIconButton(
                        icon: action.icon,
                        badge: action.badge,
                        accessibilityLabel: action.accessibilityLabel,
                        action: action.action
                    )
                }
            }
        )
    }
}

// MARK: - View Extension

extension View {
    /// Places a PDS navigation bar over the top of the view.
    ///
    /// The view's content scrolls beneath the bar, and the system softens it under the bar's edge.
    public func pdsNavigationBar(
        title: String,
        subtitle: String? = nil,
        style: PDSNavigationBarStyle = .standard,
        showBackButton: Bool = true,
        leadingActions: [PDSNavigationAction] = [],
        trailingActions: [PDSNavigationAction] = [],
        onBack: (() -> Void)? = nil
    ) -> some View {
        safeAreaBar(edge: .top, spacing: 0) {
            PDSSimpleNavigationBar(
                title: title,
                subtitle: subtitle,
                style: style,
                showBackButton: showBackButton,
                leadingActions: leadingActions,
                trailingActions: trailingActions,
                onBack: onBack
            )
        }
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSNavigationBarPreview: View {
    var body: some View {
        NavigationBarPreview()
    }
}

#Preview("Navigation Bar Variants") {
    PDSNavigationBarPreview()
}

struct NavigationBarPreview: View {
    @State private var searchText = ""
    
    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.xl) {
                // Standard Navigation Bar
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("Standard")
                        .typography(Typography.headline4Emphasized)
                        .foregroundColor(Colors.textPrimary)
                        .padding(.horizontal, Spacing.lg)
                    
                    PDSSimpleNavigationBar(
                        title: "Messages",
                        trailingActions: [
                            PDSNavigationAction(icon: "square.and.pencil", accessibilityLabel: "Compose") {},
                            PDSNavigationAction(icon: "ellipsis", accessibilityLabel: "More") {}
                        ]
                    )
                }
                
                // With Subtitle
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("With Subtitle")
                        .typography(Typography.headline4Emphasized)
                        .foregroundColor(Colors.textPrimary)
                        .padding(.horizontal, Spacing.lg)
                    
                    PDSSimpleNavigationBar(
                        title: "Settings",
                        subtitle: "Account & Privacy",
                        trailingActions: [
                            PDSNavigationAction(icon: "questionmark.circle", accessibilityLabel: "Help") {}
                        ]
                    )
                }
                
                // With Badges
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("With Badges")
                        .typography(Typography.headline4Emphasized)
                        .foregroundColor(Colors.textPrimary)
                        .padding(.horizontal, Spacing.lg)
                    
                    PDSSimpleNavigationBar(
                        title: "Home",
                        showBackButton: false,
                        trailingActions: [
                            PDSNavigationAction(icon: "bell", badge: .count(5), accessibilityLabel: "Notifications") {},
                            PDSNavigationAction(icon: "message", badge: .dot, accessibilityLabel: "Messages") {}
                        ]
                    )
                }
                
                // Search Navigation Bar
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("Search Bar")
                        .typography(Typography.headline4Emphasized)
                        .foregroundColor(Colors.textPrimary)
                        .padding(.horizontal, Spacing.lg)
                    
                    PDSSearchNavigationBar(
                        searchText: $searchText,
                        placeholder: "Search messages..."
                    )
                }
                
                // Profile Navigation Bar
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("Profile Header")
                        .typography(Typography.headline4Emphasized)
                        .foregroundColor(Colors.textPrimary)
                        .padding(.horizontal, Spacing.lg)
                    
                    PDSProfileNavigationBar(
                        title: "Jane Doe",
                        subtitle: "Online",
                        showBackButton: true,
                        trailingActions: [
                            PDSNavigationAction(icon: "phone", accessibilityLabel: "Call") {},
                            PDSNavigationAction(icon: "video", accessibilityLabel: "Video") {},
                            PDSNavigationAction(icon: "info.circle", accessibilityLabel: "Info") {}
                        ]
                    )
                }
                
                // On Image Context
                VStack(alignment: .leading, spacing: Spacing.xs) {
                    Text("On Image")
                        .typography(Typography.headline4Emphasized)
                        .foregroundColor(Colors.textPrimary)
                        .padding(.horizontal, Spacing.lg)
                    
                    ZStack(alignment: .top) {
                        LinearGradient(
                            colors: [Colors.gray700, Colors.gray400],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: 120)
                        
                        PDSSimpleNavigationBar(
                            title: "Photo",
                            style: .transparent,
                            context: .onImage,
                            trailingActions: [
                                PDSNavigationAction(icon: "square.and.arrow.up", accessibilityLabel: "Share") {},
                                PDSNavigationAction(icon: "trash", accessibilityLabel: "Delete") {}
                            ]
                        )
                    }
                    .clipShape(RoundedRectangle(cornerRadius: CornerRadius.large))
                    .padding(.horizontal, Spacing.lg)
                }
                
                // Common Icon Examples
                VStack(alignment: .leading, spacing: Spacing.md) {
                    Text("Common Nav Icons")
                        .typography(Typography.headline4Emphasized)
                        .foregroundColor(Colors.textPrimary)
                        .padding(.horizontal, Spacing.lg)
                    
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: Spacing.md) {
                        ForEach([
                            ("chevron.left", "Back"),
                            ("xmark", "Close"),
                            ("ellipsis", "More"),
                            ("gear", "Settings"),
                            ("bell", "Alerts"),
                            ("magnifyingglass", "Search"),
                            ("plus", "Add"),
                            ("square.and.pencil", "Edit"),
                            ("square.and.arrow.up", "Share"),
                            ("trash", "Delete")
                        ], id: \.0) { icon, label in
                            VStack(spacing: Spacing.xs) {
                                Image(systemName: icon)
                                    .font(.system(size: IconSize.large, weight: .medium))
                                    .foregroundStyle(Colors.iconPrimary)
                                    .frame(width: 44, height: 44)
                                    .background(
                                        Circle()
                                            .fill(Colors.backgroundSubtle)
                                    )
                                
                                Text(label)
                                    .typography(Typography.caption2)
                                    .foregroundColor(Colors.textSecondary)
                            }
                        }
                    }
                    .padding(.horizontal, Spacing.lg)
                }
            }
            .padding(.vertical, Spacing.lg)
        }
        .background(Colors.backgroundSurface)
    }
}
