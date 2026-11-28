//
//  PDSAvatar.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  A profile photo/avatar component supporting multiple sizes,
//  image sources, status badges, and group stacking.
//

import SwiftUI

// MARK: - Avatar Size

/// Standard sizes for PDSAvatar
public enum PDSAvatarSize: CGFloat {
    case xSmall = 24   // Inline mentions, compact lists
    case small = 32    // List cells, comments
    case medium = 40   // Standard list cells, cards
    case large = 56    // Profile headers, chat
    case xLarge = 80   // Profile pages, settings
    
    /// Icon size relative to avatar size
    public var iconSize: CGFloat {
        rawValue * 0.45
    }
    
    /// Font size for initials
    public var initialsFont: Font {
        switch self {
        case .xSmall: return .system(size: IconSize.xxSmall, weight: .semibold)
        case .small: return .system(size: IconSize.xSmall, weight: .semibold)
        case .medium: return .system(size: IconSize.small, weight: .semibold)
        case .large: return .system(size: IconSize.large, weight: .semibold)
        case .xLarge: return .system(size: IconSize.xxLarge, weight: .semibold)
        }
    }
    
    /// Badge size relative to avatar size
    public var badgeSize: CGFloat {
        switch self {
        case .xSmall: return 8
        case .small: return 10
        case .medium: return 12
        case .large: return 16
        case .xLarge: return 20
        }
    }
    
    /// Badge offset from edge
    public var badgeOffset: CGFloat {
        switch self {
        case .xSmall: return 1
        case .small: return 1
        case .medium: return 2
        case .large: return 2
        case .xLarge: return 3
        }
    }
}

// MARK: - Avatar Badge Type

/// Badge types for status indicators
public enum PDSAvatarBadgeType {
    case online                    // Green dot
    case offline                   // Gray dot
    case away                      // Yellow dot
    case count(Int)                // Notification count
    case icon(String)              // Custom SF Symbol
    
    public var color: Color {
        switch self {
        case .online: return Colors.avatarOnlineIndicator
        case .offline: return Colors.avatarOfflineIndicator
        case .away: return Colors.warning
        case .count: return Colors.negative
        case .icon: return Colors.accent
        }
    }
}

// MARK: - Avatar Source

/// Image source for PDSAvatar
///
/// Usage:
/// ```swift
/// PDSAvatar(source: .url(profileURL, fallback: "JD"))
/// PDSAvatar(source: .asset("profile_photo"))
/// PDSAvatar(source: .initials("JD"))
/// ```
public enum PDSAvatarSource {
    /// Remote URL with optional initials fallback
    case url(URL?, fallback: String? = nil)
    
    /// Local asset image
    case asset(String)
    
    /// SF Symbol icon
    case systemImage(String)
    
    /// Text initials (2 characters max displayed)
    case initials(String)
    
    /// Default placeholder icon
    case placeholder
}

// MARK: - PDSAvatar View

/// A profile photo/avatar component
///
/// Usage:
/// ```swift
/// // With source enum (recommended)
/// PDSAvatar(source: .url(profileURL, fallback: "JD"), size: .medium)
/// PDSAvatar(source: .initials("JD"), size: .large, badge: .online)
///
/// // Convenience initializers
/// PDSAvatar(url: profileURL, size: .medium)
/// PDSAvatar(initials: "JD", size: .large)
/// PDSAvatar(size: .medium)  // Placeholder
///
/// // Custom pixel size
/// PDSAvatar(source: .initials("JD"), size: 36)
/// ```
public struct PDSAvatar: View {
    // MARK: - Properties
    
    private let source: PDSAvatarSource
    private let sizeValue: CGFloat
    private let sizeEnum: PDSAvatarSize?
    private let badge: PDSAvatarBadgeType?
    
    // MARK: - Primary Initializer
    
    /// Creates an avatar with a source, size, and optional badge
    /// - Parameters:
    ///   - source: Image source (url, asset, initials, etc.)
    ///   - size: Standard size enum
    ///   - badge: Optional status badge
    public init(source: PDSAvatarSource, size: PDSAvatarSize = .medium, badge: PDSAvatarBadgeType? = nil) {
        self.source = source
        self.sizeValue = size.rawValue
        self.sizeEnum = size
        self.badge = badge
    }
    
    /// Creates an avatar with a source and custom pixel size
    /// - Parameters:
    ///   - source: Image source (url, asset, initials, etc.)
    ///   - size: Custom size in points
    ///   - badge: Optional status badge
    public init(source: PDSAvatarSource, size: CGFloat, badge: PDSAvatarBadgeType? = nil) {
        self.source = source
        self.sizeValue = size
        self.sizeEnum = nil
        self.badge = badge
    }
    
    // MARK: - Convenience Initializers
    
    /// Creates an avatar with a remote URL
    public init(url: URL?, size: PDSAvatarSize = .medium, badge: PDSAvatarBadgeType? = nil) {
        self.init(source: .url(url), size: size, badge: badge)
    }
    
    /// Creates an avatar with a remote URL (custom size)
    public init(url: URL?, size: CGFloat, badge: PDSAvatarBadgeType? = nil) {
        self.init(source: .url(url), size: size, badge: badge)
    }
    
    /// Creates an avatar with URL and initials fallback
    public init(url: URL?, fallbackInitials: String?, size: PDSAvatarSize = .medium, badge: PDSAvatarBadgeType? = nil) {
        self.init(source: .url(url, fallback: fallbackInitials), size: size, badge: badge)
    }
    
    /// Creates an avatar with URL and initials fallback (custom size)
    public init(url: URL?, fallbackInitials: String?, size: CGFloat, badge: PDSAvatarBadgeType? = nil) {
        self.init(source: .url(url, fallback: fallbackInitials), size: size, badge: badge)
    }
    
    /// Creates an avatar with an asset image
    public init(image: String, size: PDSAvatarSize = .medium, badge: PDSAvatarBadgeType? = nil) {
        self.init(source: .asset(image), size: size, badge: badge)
    }
    
    /// Creates an avatar with an asset image (custom size)
    public init(image: String, size: CGFloat, badge: PDSAvatarBadgeType? = nil) {
        self.init(source: .asset(image), size: size, badge: badge)
    }
    
    /// Creates an avatar with initials
    public init(initials: String, size: PDSAvatarSize = .medium, badge: PDSAvatarBadgeType? = nil) {
        self.init(source: .initials(initials), size: size, badge: badge)
    }
    
    /// Creates an avatar with initials (custom size)
    public init(initials: String, size: CGFloat, badge: PDSAvatarBadgeType? = nil) {
        self.init(source: .initials(initials), size: size, badge: badge)
    }
    
    /// Creates an avatar with an SF Symbol
    public init(systemImage: String, size: PDSAvatarSize = .medium, badge: PDSAvatarBadgeType? = nil) {
        self.init(source: .systemImage(systemImage), size: size, badge: badge)
    }
    
    /// Creates an avatar with an SF Symbol (custom size)
    public init(systemImage: String, size: CGFloat, badge: PDSAvatarBadgeType? = nil) {
        self.init(source: .systemImage(systemImage), size: size, badge: badge)
    }
    
    /// Creates an avatar with default placeholder
    public init(size: PDSAvatarSize = .medium, badge: PDSAvatarBadgeType? = nil) {
        self.init(source: .placeholder, size: size, badge: badge)
    }
    
    // MARK: - Computed Properties
    
    private var iconSize: CGFloat {
        sizeEnum?.iconSize ?? (sizeValue * 0.45)
    }
    
    private var badgeSize: CGFloat {
        sizeEnum?.badgeSize ?? (sizeValue * 0.3)
    }
    
    private var badgeOffset: CGFloat {
        sizeEnum?.badgeOffset ?? (sizeValue * 0.05)
    }
    
    private var initialsFont: Font {
        sizeEnum?.initialsFont ?? .system(size: sizeValue * 0.35, weight: .semibold)
    }
    
    // MARK: - Body
    
    public var body: some View {
        ZStack(alignment: .bottomTrailing) {
            // Main avatar
            actorContent
                .frame(width: sizeValue, height: sizeValue)
                .clipShape(Circle())
            
            // Badge overlay
            if let badge = badge {
                PDSAvatarBadge(type: badge, size: badgeSize)
                    .offset(x: badgeOffset, y: badgeOffset)
            }
        }
    }
    
    // MARK: - Avatar Content
    
    @ViewBuilder
    private var actorContent: some View {
        switch source {
        case .url(let url, let fallback):
            if let url = url {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        fallbackView(fallback)
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    case .failure:
                        fallbackView(fallback)
                    @unknown default:
                        fallbackView(fallback)
                    }
                }
            } else {
                fallbackView(fallback)
            }
            
        case .asset(let imageName):
            if let uiImage = UIImage(named: imageName) {
                Image(uiImage: uiImage)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } else {
                placeholderView
            }
            
        case .systemImage(let systemName):
            systemImageView(systemName)
            
        case .initials(let text):
            initialsView(text)
            
        case .placeholder:
            placeholderView
        }
    }
    
    @ViewBuilder
    private func fallbackView(_ initials: String?) -> some View {
        if let initials = initials, !initials.isEmpty {
            initialsView(initials)
        } else {
            placeholderView
        }
    }
    
    private var placeholderView: some View {
        ZStack {
            Circle()
                .fill(Colors.avatarPlaceholderBackground)
            
            Image(systemName: "person.fill")
                .font(.system(size: iconSize))
                .foregroundColor(Colors.iconPlaceholder)
        }
    }
    
    private func systemImageView(_ systemName: String) -> some View {
        ZStack {
            Circle()
                .fill(Colors.avatarPlaceholderBackground)
            
            Image(systemName: systemName)
                .font(.system(size: iconSize))
                .foregroundColor(Colors.iconPlaceholder)
        }
    }
    
    private func initialsView(_ text: String) -> some View {
        ZStack {
            Circle()
                .fill(Colors.avatarInitialsBackground)
            
            Text(String(text.prefix(2)).uppercased())
                .font(initialsFont)
                .foregroundColor(Colors.textPrimaryOnEmphasis)
        }
    }
}

// MARK: - PDSAvatarBadge

/// Badge component for status indicators
public struct PDSAvatarBadge: View {
    public let type: PDSAvatarBadgeType
    public let size: CGFloat

    public init(
        type: PDSAvatarBadgeType,
        size: CGFloat
    ) {
        self.type = type
        self.size = size
    }
    
    public var body: some View {
        Group {
            switch type {
            case .online, .offline, .away:
                Circle()
                    .fill(type.color)
                    .frame(width: size, height: size)
                    .overlay(
                        Circle()
                            .stroke(Colors.backgroundSurface, lineWidth: size * 0.15)
                    )
                    .accessibilityLabel(statusLabel)
                
            case .count(let count):
                let displayCount = count > 99 ? "99+" : "\(count)"
                Text(displayCount)
                    .font(.system(size: size * 0.6, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, size * 0.3)
                    .frame(minWidth: size, minHeight: size)
                    .background(
                        Capsule()
                            .fill(type.color)
                    )
                    .overlay(
                        Capsule()
                            .stroke(Colors.backgroundSurface, lineWidth: size * 0.12)
                    )
                
            case .icon(let systemName):
                Image(systemName: systemName)
                    .font(.system(size: size * 0.6, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: size, height: size)
                    .background(
                        Circle()
                            .fill(type.color)
                    )
                    .overlay(
                        Circle()
                            .stroke(Colors.backgroundSurface, lineWidth: size * 0.12)
                    )
            }
        }
    }

    private var statusLabel: String {
        switch type {
        case .online: return "Online"
        case .offline: return "Offline"
        case .away: return "Away"
        case .count(let count): return "\(count) notifications"
        case .icon: return ""
        }
    }
}

// MARK: - PDSAvatarStack

/// A stack of overlapping actors for group displays
///
/// Usage:
/// ```swift
/// PDSAvatarStack(urls: [url1, url2, url3], size: .small, maxVisible: 3)
/// PDSAvatarStack(sources: [.initials("JD"), .initials("AB")], size: .medium)
/// // With custom border color to match background
/// PDSAvatarStack(urls: urls, borderColor: Colors.backgroundSurface)
/// ```
public struct PDSAvatarStack: View {
    public let sources: [PDSAvatarSource]
    public let size: PDSAvatarSize
    public let maxVisible: Int
    public let borderColor: Color
    
    private var overlapOffset: CGFloat {
        size.rawValue * 0.24
    }
    
    private var visibleSources: [PDSAvatarSource] {
        Array(sources.prefix(maxVisible))
    }
    
    private var overflowCount: Int {
        max(0, sources.count - maxVisible)
    }
    
    /// Creates a stack with source enums
    public init(sources: [PDSAvatarSource], size: PDSAvatarSize = .small, maxVisible: Int = 3, borderColor: Color = Colors.backgroundSurface) {
        self.sources = sources
        self.size = size
        self.maxVisible = maxVisible
        self.borderColor = borderColor
    }
    
    /// Creates a stack with URLs
    public init(urls: [URL?], size: PDSAvatarSize = .small, maxVisible: Int = 3, borderColor: Color = Colors.backgroundSurface) {
        self.sources = urls.map { PDSAvatarSource.url($0) }
        self.size = size
        self.maxVisible = maxVisible
        self.borderColor = borderColor
    }
    
    /// Creates a stack with initials
    public init(initials: [String], size: PDSAvatarSize = .small, maxVisible: Int = 3, borderColor: Color = Colors.backgroundSurface) {
        self.sources = initials.map { PDSAvatarSource.initials($0) }
        self.size = size
        self.maxVisible = maxVisible
        self.borderColor = borderColor
    }
    
    public var body: some View {
        HStack(spacing: -overlapOffset) {
            ForEach(Array(visibleSources.enumerated()), id: \.offset) { index, source in
                PDSAvatar(source: source, size: size)
                    .overlay(
                        Circle()
                            .stroke(borderColor, lineWidth: 2)
                    )
                    .zIndex(Double(visibleSources.count - index))
            }
            
            if overflowCount > 0 {
                overflowBadge
                    .zIndex(0)
            }
        }
    }
    
    private var overflowBadge: some View {
        ZStack {
            Circle()
                .fill(Colors.avatarPlaceholderBackground)
            
            Image(systemName: "person.fill")
                .font(.system(size: size.rawValue * 0.45))
                .foregroundColor(Colors.iconPlaceholder)
            
            Circle()
                .fill(Color.black.opacity(0.4))
            
            Image(systemName: "ellipsis")
                .font(.system(size: size.rawValue * 0.35, weight: .bold))
                .foregroundColor(.white)
        }
        .frame(width: size.rawValue, height: size.rawValue)
        .clipShape(Circle())
        .overlay(
            Circle()
                .stroke(borderColor, lineWidth: 2)
        )
        .accessibilityLabel("More people")
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSAvatarPreview: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                Text("Avatar Sizes")
                    .typography(Typography.headline2Emphasized)
                    .foregroundColor(Colors.textPrimary)
            
                HStack(spacing: Spacing.md) {
                    VStack {
                        PDSAvatar(size: .xSmall)
                        Text("24")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                
                    VStack {
                        PDSAvatar(size: .small)
                        Text("32")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                
                    VStack {
                        PDSAvatar(size: .medium)
                        Text("40")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                
                    VStack {
                        PDSAvatar(size: .large)
                        Text("56")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                
                    VStack {
                        PDSAvatar(size: .xLarge)
                        Text("80")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                Text("Source Types")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                HStack(spacing: Spacing.md) {
                    VStack {
                        PDSAvatar(source: .placeholder, size: .large)
                        Text("Placeholder")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                
                    VStack {
                        PDSAvatar(source: .systemImage("star.fill"), size: .large)
                        Text("SF Symbol")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                
                    VStack {
                        PDSAvatar(source: .initials("JD"), size: .large)
                        Text("Initials")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                
                    VStack {
                        PDSAvatar(source: .url(nil, fallback: "AB"), size: .large)
                        Text("URL + Fallback")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                Text("Badge Types")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                HStack(spacing: Spacing.md) {
                    VStack {
                        PDSAvatar(initials: "AB", size: .large, badge: .online)
                        Text("Online")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                
                    VStack {
                        PDSAvatar(initials: "CD", size: .large, badge: .offline)
                        Text("Offline")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                
                    VStack {
                        PDSAvatar(initials: "EF", size: .large, badge: .away)
                        Text("Away")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                
                    VStack {
                        PDSAvatar(initials: "GH", size: .large, badge: .count(5))
                        Text("Count")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                
                    VStack {
                        PDSAvatar(initials: "IJ", size: .large, badge: .icon("checkmark"))
                        Text("Icon")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                Text("Avatar Stack")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
            
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    HStack {
                        PDSAvatarStack(
                            sources: [.initials("AB"), .initials("CD"), .initials("EF")],
                            size: .medium,
                            maxVisible: 3
                        )
                        Spacer()
                        Text("3 actors")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                
                    HStack {
                        PDSAvatarStack(
                            initials: ["AB", "CD", "EF", "GH", "IJ"],
                            size: .medium,
                            maxVisible: 3
                        )
                        Spacer()
                        Text("5 actors, max 3")
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                    }
                }
            }
            .padding(Spacing.lg)
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview("Avatar Sizes") {
    PDSAvatarPreview()
}
