//
//  PDSPostCard.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  A full feed post: composes PDSPostHeader, body text, PDSMedia,
//  and the PDSPostActions icon row inside an outlined card.
//
//  Usage:
//  ```swift
//  PDSPostCard(
//      authorName: "Sarah Chen",
//      timestamp: "1 hr. ago",
//      content: "Morning walk on the beach.",
//      likeCount: 85,
//      commentCount: 12,
//      onLike: { }
//  )
//  ```
//

import SwiftUI

public struct PDSPostCard: View {
    public let authorName: String
    public let authorInitials: String?
    public let isVerified: Bool
    public let timestamp: String
    public let content: String
    public let mediaImage: String?
    public let likeCount: Int
    public let commentCount: Int
    public let shareCount: Int
    public let isLiked: Bool
    public let isSaved: Bool
    public let onAuthorTap: (() -> Void)?
    public let onLike: (() -> Void)?
    public let onComment: (() -> Void)?
    public let onShare: (() -> Void)?
    public let onSave: (() -> Void)?

    public init(
        authorName: String,
        authorInitials: String? = nil,
        isVerified: Bool = false,
        timestamp: String,
        content: String,
        mediaImage: String? = nil,
        likeCount: Int = 0,
        commentCount: Int = 0,
        shareCount: Int = 0,
        isLiked: Bool = false,
        isSaved: Bool = false,
        onAuthorTap: (() -> Void)? = nil,
        onLike: (() -> Void)? = nil,
        onComment: (() -> Void)? = nil,
        onShare: (() -> Void)? = nil,
        onSave: (() -> Void)? = nil
    ) {
        self.authorName = authorName
        self.authorInitials = authorInitials
        self.isVerified = isVerified
        self.timestamp = timestamp
        self.content = content
        self.mediaImage = mediaImage
        self.likeCount = likeCount
        self.commentCount = commentCount
        self.shareCount = shareCount
        self.isLiked = isLiked
        self.isSaved = isSaved
        self.onAuthorTap = onAuthorTap
        self.onLike = onLike
        self.onComment = onComment
        self.onShare = onShare
        self.onSave = onSave
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            PDSPostHeader(
                authorName: authorName,
                authorInitials: authorInitials,
                timestamp: timestamp,
                isVerified: isVerified,
                onAuthorTap: onAuthorTap
            )

            Text(content)
                .typography(Typography.body3)
                .foregroundColor(Colors.textPrimary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.horizontal, Spacing.cardPadding)
                .padding(.bottom, Spacing.sm)

            if let mediaImage = mediaImage {
                PDSMedia(ratio: .ratio3x2, cornerRadius: CornerRadius.media) {
                    Image(mediaImage)
                        .resizable()
                }
                .padding(.horizontal, Spacing.cardPadding)
                .padding(.bottom, Spacing.xxs)
            }

            PDSPostActions(
                isLiked: isLiked,
                likeCount: likeCount,
                commentCount: commentCount,
                shareCount: shareCount,
                isSaved: isSaved,
                onLike: { onLike?() },
                onComment: { onComment?() },
                onShare: { onShare?() },
                onSave: onSave
            )
        }
        .background(Colors.backgroundCard)
        .clipShape(RoundedRectangle(cornerRadius: CornerRadius.card))
        .overlay(
            RoundedRectangle(cornerRadius: CornerRadius.card)
                .strokeBorder(Colors.separator, lineWidth: 1)
        )
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSPostCardPreview: View {
    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.sm) {
                PDSPostCard(
                    authorName: "Sarah Chen",
                    authorInitials: "SC",
                    isVerified: true,
                    timestamp: "1 hr. ago",
                    content: "Just finished a morning walk on the beach. Nothing beats watching the sunrise!",
                    likeCount: 85,
                    commentCount: 12,
                    shareCount: 3,
                    isLiked: true,
                onSave: { }
                )
                PDSPostCard(
                    authorName: "Emily Rodriguez",
                    authorInitials: "ER",
                    timestamp: "4 hr. ago",
                    content: "Shipped a major feature today. So proud of our team for making this happen.",
                    likeCount: 490,
                    commentCount: 45,
                    shareCount: 8
                )
            }
            .padding(.vertical, Spacing.sm)
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview {
    PDSPostCardPreview()
}
