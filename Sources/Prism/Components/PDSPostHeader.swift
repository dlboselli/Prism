//
//  PDSPostHeader.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  Post header components for displaying author info, timestamps,
//  privacy settings, verification badges, and action menus.
//  Supports standard and compact variants.
//
//  Usage:
//  ```swift
//  // Standard header
//  PDSPostHeader(
//      authorName: "John Doe",
//      authorInitials: "JD",
//      subtitle: "San Francisco, CA",
//      timestamp: "2h ago",
//      privacy: .friends,
//      isVerified: true,
//      onAuthorTap: { },
//      onMoreTap: { }
//  )
//
//  // Compact header
//  PDSPostHeaderCompact(
//      authorName: "Jane Smith",
//      timestamp: "1d ago"
//  )
//  ```
//

import SwiftUI

// MARK: - Post Header Privacy

public enum PDSPostPrivacy {
    case `public`
    case friends
    case friendsExcept
    case specificFriends
    case onlyMe
    case custom
    
    public var icon: String {
        switch self {
        case .public: return "globe"
        case .friends: return "person.2.fill"
        case .friendsExcept: return "person.2.fill"
        case .specificFriends: return "person.fill"
        case .onlyMe: return "lock.fill"
        case .custom: return "gearshape.fill"
        }
    }
}

// MARK: - PDSPostHeader

/// A post header component displaying author avatar, name, timestamp, privacy, and actions
public struct PDSPostHeader: View {
    public let authorName: String
    public let authorURL: URL?
    public let authorInitials: String?
    public let subtitle: String?
    public let timestamp: String
    public let privacy: PDSPostPrivacy?
    public let isVerified: Bool
    public let isSponsored: Bool
    public let onAuthorTap: (() -> Void)?
    public let onMoreTap: (() -> Void)?
    public let onCloseTap: (() -> Void)?
    
    public init(
        authorName: String,
        authorURL: URL? = nil,
        authorInitials: String? = nil,
        subtitle: String? = nil,
        timestamp: String,
        privacy: PDSPostPrivacy? = nil,
        isVerified: Bool = false,
        isSponsored: Bool = false,
        onAuthorTap: (() -> Void)? = nil,
        onMoreTap: (() -> Void)? = nil,
        onCloseTap: (() -> Void)? = nil
    ) {
        self.authorName = authorName
        self.authorURL = authorURL
        self.authorInitials = authorInitials
        self.subtitle = subtitle
        self.timestamp = timestamp
        self.privacy = privacy
        self.isVerified = isVerified
        self.isSponsored = isSponsored
        self.onAuthorTap = onAuthorTap
        self.onMoreTap = onMoreTap
        self.onCloseTap = onCloseTap
    }
    
    public var body: some View {
        HStack(alignment: .center, spacing: Spacing.sm) {
            // Author avatar
            Button(action: { onAuthorTap?() }) {
                PDSAvatar(
                    url: authorURL,
                    fallbackInitials: authorInitials ?? String(authorName.prefix(2)),
                    size: .medium
                )
            }
            .buttonStyle(.plain)
            
            // Author info
            VStack(alignment: .leading, spacing: 0) {
                // Name and verified badge
                HStack(alignment: .firstTextBaseline, spacing: Spacing.xxs) {
                    Button(action: { onAuthorTap?() }) {
                        Text(authorName)
                            .typography(Typography.headline4)
                            .foregroundColor(Colors.textPrimary)
                    }
                    .buttonStyle(.plain)
                    
                    if isVerified {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: IconSize.small))
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(.white, Colors.accent)
                    }
                }
                
                // Subtitle (e.g., "is with John Doe at Location")
                if let subtitle = subtitle {
                    Text(subtitle)
                        .typography(Typography.caption2)
                        .foregroundColor(Colors.textSecondary)
                        .lineLimit(1)
                }
                
                // Timestamp, privacy, and sponsored
                HStack(spacing: Spacing.xxs) {
                    Text(timestamp)
                        .typography(Typography.caption2)
                        .foregroundColor(Colors.textSecondary)
                    
                    if let privacy = privacy {
                        Text("·")
                            .foregroundColor(Colors.textSecondary)
                        
                        Image(systemName: privacy.icon)
                            .font(.system(size: IconSize.xxSmall))
                            .foregroundColor(Colors.iconSecondary)
                    }
                    
                    if isSponsored {
                        Text("·")
                            .foregroundColor(Colors.textSecondary)
                        
                        Text("Sponsored")
                            .typography(Typography.caption2)
                            .foregroundColor(Colors.textSecondary)
                    }
                }
            }
            
            Spacer()
            
            // Action buttons
            HStack(spacing: Spacing.xxs) {
                if onMoreTap != nil {
                    Button(action: { onMoreTap?() }) {
                        Image(systemName: "ellipsis")
                            .font(.system(size: 18))
                            .foregroundColor(Colors.iconSecondary)
                            .frame(width: 36, height: 36)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("More options")
                }

                if onCloseTap != nil {
                    Button(action: { onCloseTap?() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: IconSize.medium, weight: .medium))
                            .foregroundColor(Colors.iconSecondary)
                            .frame(width: 36, height: 36)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Hide post")
                }
            }
        }
        .padding(.horizontal, Spacing.md)
        .padding(.vertical, Spacing.sm)
    }
}

// MARK: - PDSPostHeaderCompact

/// A compact post header for feeds with limited space
public struct PDSPostHeaderCompact: View {
    public let authorName: String
    public let authorURL: URL?
    public let authorInitials: String?
    public let timestamp: String
    public let isVerified: Bool
    public let onAuthorTap: (() -> Void)?
    
    public init(
        authorName: String,
        authorURL: URL? = nil,
        authorInitials: String? = nil,
        timestamp: String,
        isVerified: Bool = false,
        onAuthorTap: (() -> Void)? = nil
    ) {
        self.authorName = authorName
        self.authorURL = authorURL
        self.authorInitials = authorInitials
        self.timestamp = timestamp
        self.isVerified = isVerified
        self.onAuthorTap = onAuthorTap
    }
    
    public var body: some View {
        HStack(spacing: Spacing.xs) {
            Button(action: { onAuthorTap?() }) {
                PDSAvatar(
                    url: authorURL,
                    fallbackInitials: authorInitials ?? String(authorName.prefix(2)),
                    size: .small
                )
            }
            .buttonStyle(.plain)
            
            HStack(spacing: Spacing.xxs) {
                Button(action: { onAuthorTap?() }) {
                    Text(authorName)
                        .typography(Typography.button3)
                        .foregroundColor(Colors.textPrimary)
                }
                .buttonStyle(.plain)
                
                if isVerified {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: IconSize.xSmall))
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(.white, Colors.accent)
                }
                
                Text("·")
                    .foregroundColor(Colors.textSecondary)
                
                Text(timestamp)
                    .typography(Typography.caption2)
                    .foregroundColor(Colors.textSecondary)
            }
        }
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSPostHeaderPreview: View {
    var body: some View {
        VStack(spacing: 0) {
            PDSPostHeader(
                authorName: "John Doe",
                authorInitials: "JD",
                timestamp: "2h",
                privacy: .public,
                onMoreTap: {}
            )
        
            Rectangle()
                .fill(Colors.separator)
                .frame(height: 1)
        
            PDSPostHeader(
                authorName: "Jane Smith",
                authorInitials: "JS",
                subtitle: "is at San Francisco, CA",
                timestamp: "5h",
                privacy: .friends,
                isVerified: true,
                onMoreTap: {},
                onCloseTap: {}
            )
        
            Rectangle()
                .fill(Colors.separator)
                .frame(height: 1)
        
            PDSPostHeader(
                authorName: "Prism Tech",
                authorInitials: "PT",
                timestamp: "Sponsored",
                isVerified: true,
                isSponsored: true,
                onMoreTap: {},
                onCloseTap: {}
            )
        
            Rectangle()
                .fill(Colors.separator)
                .frame(height: 1)
        
            // Compact variant
            VStack(alignment: .leading, spacing: Spacing.sm) {
                Text("Compact Variant")
                    .typography(PDSTextScale.content.headline)
                    .foregroundColor(Colors.textPrimary)
                    .padding(.horizontal, Spacing.md)
            
                PDSPostHeaderCompact(
                    authorName: "John Doe",
                    authorInitials: "JD",
                    timestamp: "2h",
                    isVerified: true
                )
                .padding(.horizontal, Spacing.md)
            }
            .padding(.vertical, Spacing.sm)
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview("PDSPostHeader") {
    PDSPostHeaderPreview()
}

