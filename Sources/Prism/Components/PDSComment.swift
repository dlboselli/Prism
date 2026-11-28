//
//  PDSComment.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  Comment components for displaying user comments with author info,
//  text content, timestamps, likes, and reply functionality.
//  Supports threaded comments with PDSCommentThread.
//
//  Usage:
//  ```swift
//  // Single comment
//  PDSComment(
//      authorName: "John Doe",
//      authorInitials: "JD",
//      text: "Great post!",
//      timestamp: "2h ago",
//      likeCount: 5,
//      onLike: { },
//      onReply: { }
//  )
//
//  // Threaded comments
//  PDSCommentThread(
//      comment: comment,
//      replies: replies,
//      showReplies: true,
//      onToggleReplies: { }
//  )
//  ```
//

import SwiftUI

// MARK: - PDSComment

/// A comment component displaying author avatar, name, text, and metadata
public struct PDSComment: View {
    public let authorName: String
    public let authorURL: URL?
    public let authorInitials: String?
    public let text: String
    public let image: Image?
    public let timestamp: String
    public let isVerified: Bool
    public let likeCount: Int
    public let isLiked: Bool
    public let onLike: (() -> Void)?
    public let onReply: (() -> Void)?
    public let onAuthorTap: (() -> Void)?
    
    public init(
        authorName: String,
        authorURL: URL? = nil,
        authorInitials: String? = nil,
        text: String,
        image: Image? = nil,
        timestamp: String,
        isVerified: Bool = false,
        likeCount: Int = 0,
        isLiked: Bool = false,
        onLike: (() -> Void)? = nil,
        onReply: (() -> Void)? = nil,
        onAuthorTap: (() -> Void)? = nil
    ) {
        self.authorName = authorName
        self.authorURL = authorURL
        self.authorInitials = authorInitials
        self.text = text
        self.image = image
        self.timestamp = timestamp
        self.isVerified = isVerified
        self.likeCount = likeCount
        self.isLiked = isLiked
        self.onLike = onLike
        self.onReply = onReply
        self.onAuthorTap = onAuthorTap
    }
    
    public var body: some View {
        HStack(alignment: .top, spacing: Spacing.sm) {
            // Author avatar
            Button(action: { onAuthorTap?() }) {
                PDSAvatar(
                    url: authorURL,
                    fallbackInitials: authorInitials ?? String(authorName.prefix(2)),
                    size: .small
                )
            }
            .buttonStyle(.plain)
            
            VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                // Author name and verified badge
                HStack(spacing: Spacing.xxs) {
                    Button(action: { onAuthorTap?() }) {
                        Text(authorName)
                            .typography(Typography.body4Link)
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
                
                // Comment text
                if !text.isEmpty {
                    Text(text)
                        .typography(Typography.body4)
                        .foregroundColor(Colors.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                
                // Image attachment
                if let image = image {
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(maxWidth: .infinity)
                        .frame(maxHeight: 200)
                        .clipped()
                        .clipShape(RoundedRectangle(cornerRadius: CornerRadius.large))
                        .padding(.top, Spacing.xxs)
                }
                
                // Actions
                HStack(spacing: Spacing.md) {
                    // Like button
                    Button(action: { onLike?() }) {
                        HStack(spacing: Spacing.xxs) {
                            Image(systemName: isLiked ? "heart.fill" : "heart")
                                .font(.system(size: IconSize.small))
                                .foregroundColor(isLiked ? Colors.negative : Colors.iconSecondary)

                            if likeCount > 0 {
                                Text("\(likeCount)")
                                    .typography(Typography.caption2)
                                    .foregroundColor(Colors.textSecondary)
                            }
                        }
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(isLiked ? "Unlike" : "Like")
                    .accessibilityValue(likeCount > 0 ? "\(likeCount) likes" : "")
                    
                    // Reply button
                    Button(action: { onReply?() }) {
                        HStack(spacing: Spacing.xxs) {
                            Image(systemName: "arrowshape.turn.up.left")
                                .font(.system(size: IconSize.small))
                                .foregroundColor(Colors.iconSecondary)
                            
                            Text("Reply")
                                .typography(Typography.caption2)
                                .foregroundColor(Colors.textSecondary)
                        }
                    }
                    .buttonStyle(.plain)
                    
                    Spacer()
                }
                .padding(.top, Spacing.xxs)
            }
        }
        .pdsTextPadding(.compact)
    }
}

// MARK: - PDSCommentThread

/// A threaded comment with replies
public struct PDSCommentThread: View {
    public let comment: PDSComment
    public let replies: [PDSComment]
    public let showReplies: Bool
    public let onToggleReplies: (() -> Void)?

    public init(
        comment: PDSComment,
        replies: [PDSComment],
        showReplies: Bool,
        onToggleReplies: (() -> Void)?
    ) {
        self.comment = comment
        self.replies = replies
        self.showReplies = showReplies
        self.onToggleReplies = onToggleReplies
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            comment
            
            if !replies.isEmpty {
                Button(action: { onToggleReplies?() }) {
                    Text(showReplies ? "Hide replies" : "View \(replies.count) \(replies.count == 1 ? "reply" : "replies")")
                        .typography(Typography.caption2Emphasized)
                        .foregroundColor(Colors.textAccent)
                }
                .buttonStyle(.plain)
                .padding(.leading, 44)
                
                if showReplies {
                    VStack(spacing: 0) {
                        ForEach(0..<replies.count, id: \.self) { index in
                            replies[index]
                                .padding(.leading, 44)
                        }
                    }
                }
            }
        }
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSCommentPreview: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                PDSComment(
                    authorName: "John Doe",
                    authorInitials: "JD",
                    text: "This is a great post! Love the design.",
                    timestamp: "2h",
                    likeCount: 12,
                    isLiked: true
                )
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                PDSComment(
                    authorName: "Jane Smith",
                    authorInitials: "JS",
                    text: "Totally agree with this. The attention to detail is impressive.",
                    timestamp: "1h",
                    isVerified: true,
                    likeCount: 5
                )
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                PDSComment(
                    authorName: "David Kim",
                    authorInitials: "DK",
                    text: "Check out this view from my hike today!",
                    image: Image(systemName: "photo"),
                    timestamp: "45m",
                    likeCount: 24,
                    isLiked: true
                )
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                PDSComment(
                    authorName: "Alex Chen",
                    authorInitials: "AC",
                    text: "I have a question about the implementation. How did you handle the edge cases for the animation timing?",
                    timestamp: "30m"
                )
            }
            .padding()
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview("PDSComment") {
    PDSCommentPreview()
}

