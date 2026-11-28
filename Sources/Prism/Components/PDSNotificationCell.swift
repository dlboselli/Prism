//
//  PDSNotificationCell.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  Notification cell components for displaying activity notifications
//  with actor avatars, notification type icons, message text, timestamps,
//  and action buttons.
//
//  Usage:
//  ```swift
//  PDSNotificationCell(
//      type: .like,
//      actorName: "John Doe",
//      actorInitials: "JD",
//      message: "John Doe liked your post",
//      timestamp: "2h ago",
//      isRead: false,
//      onTap: { }
//  )
//
//  // With action buttons
//  PDSNotificationCell(
//      type: .followRequest,
//      actorName: "Jane Smith",
//      message: "Jane Smith requested to follow you",
//      timestamp: "1d ago",
//      actionButtons: [
//          PDSNotificationAction(title: "Accept", isPrimary: true) { },
//          PDSNotificationAction(title: "Decline") { }
//      ]
//  )
//  ```
//

import SwiftUI

// MARK: - Notification Type

public enum PDSNotificationType {
    case like
    case comment
    case follow
    case mention
    case share
    case reply
    case tag
    case followRequest
    case birthday
    case reminder
    case invite
    case eventInvite
    case custom(icon: String, color: Color)
    
    public var icon: String {
        switch self {
        case .like: return "heart.fill"
        case .comment: return "bubble.left.fill"
        case .follow: return "person.badge.plus.fill"
        case .mention: return "at"
        case .share: return "arrowshape.turn.up.right.fill"
        case .reply: return "arrowshape.turn.up.left.fill"
        case .tag: return "tag.fill"
        case .followRequest: return "person.2.fill"
        case .birthday: return "gift.fill"
        case .reminder: return "clock.fill"
        case .invite: return "person.3.fill"
        case .eventInvite: return "calendar"
        case .custom(let icon, _): return icon
        }
    }
    
    
    public var color: Color {
        switch self {
        case .like: return Colors.negative
        case .comment: return Colors.accent
        case .follow: return Colors.accent
        case .mention: return Colors.accent
        case .share: return Colors.positive
        case .reply: return Colors.accent
        case .tag: return Colors.warning
        case .followRequest: return Colors.accent
        case .birthday: return Colors.warning
        case .reminder: return Colors.accent
        case .invite: return Colors.accent
        case .eventInvite: return Colors.warning
        case .custom(_, let color): return color
        }
    }
}

// MARK: - PDSNotificationCell

/// A notification cell with actor avatar, notification type icon, message, and optional content preview
public struct PDSNotificationCell: View {
    public let type: PDSNotificationType
    public let actorName: String
    public let actorURL: URL?
    public let actorInitials: String?
    public let message: String
    public let timestamp: String
    public let isRead: Bool
    public let thumbnailURL: URL?
    public let thumbnailImage: String?
    public let actionButtons: [PDSNotificationAction]?
    public let customBadgeBorderColor: Color?
    public let onTap: (() -> Void)?
    public let onActorTap: (() -> Void)?
    
    /// The ring around the type badge matches the row background unless overridden
    private var badgeBorderColor: Color {
        customBadgeBorderColor ?? Colors.backgroundSurface
    }

    /// The message already starts with the name when it is written in full,
    /// so the name is spoken once
    private var spokenMessage: String {
        message.hasPrefix(actorName) ? message : "\(actorName) \(message)"
    }
    
    public init(
        type: PDSNotificationType,
        actorName: String,
        actorURL: URL? = nil,
        actorInitials: String? = nil,
        message: String,
        timestamp: String,
        isRead: Bool = false,
        thumbnailURL: URL? = nil,
        thumbnailImage: String? = nil,
        actionButtons: [PDSNotificationAction]? = nil,
        badgeBorderColor: Color? = nil,
        onTap: (() -> Void)? = nil,
        onActorTap: (() -> Void)? = nil
    ) {
        self.type = type
        self.actorName = actorName
        self.actorURL = actorURL
        self.actorInitials = actorInitials
        self.message = message
        self.timestamp = timestamp
        self.isRead = isRead
        self.thumbnailURL = thumbnailURL
        self.thumbnailImage = thumbnailImage
        self.actionButtons = actionButtons
        self.customBadgeBorderColor = badgeBorderColor
        self.onTap = onTap
        self.onActorTap = onActorTap
    }
    
    public var body: some View {
        Button(action: { onTap?() }) {
            HStack(alignment: .center, spacing: Spacing.sm) {
                // Actor with notification type badge
                actorWithBadge
                
                // Content
                VStack(alignment: .leading, spacing: PDSTextScale.compact.lineSpacing) {
                    // Message
                    HStack(alignment: .top) {
                        Text(attributedMessage)
                            .typography(Typography.body4)
                            .foregroundColor(Colors.textPrimary)
                            .lineLimit(3)
                            .fixedSize(horizontal: false, vertical: true)
                        
                        Spacer(minLength: Spacing.xs)

                        // Unread marker
                        if !isRead {
                            Circle()
                                .fill(Colors.activeDot)
                                .frame(width: Spacing.xs, height: Spacing.xs)
                                .padding(.top, Spacing.xxs)
                                .accessibilityHidden(true)
                        }

                        // Thumbnail
                        if let thumbnailImage = thumbnailImage {
                            Image(thumbnailImage)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 44, height: 44)
                                .clipShape(RoundedRectangle(cornerRadius: CornerRadius.small))
                        } else if let thumbnailURL = thumbnailURL {
                            AsyncImage(url: thumbnailURL) { phase in
                                if let image = phase.image {
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                } else {
                                    Colors.backgroundSubtle
                                }
                            }
                            .frame(width: 44, height: 44)
                            .clipShape(RoundedRectangle(cornerRadius: CornerRadius.small))
                        }
                    }
                    
                    // Timestamp
                    Text(timestamp)
                        .typography(Typography.caption2)
                        .foregroundColor(Colors.textSecondary)
                    
                    // Action buttons
                    if let actions = actionButtons, !actions.isEmpty {
                        HStack(spacing: Spacing.xs) {
                            ForEach(0..<actions.count, id: \.self) { index in
                                let action = actions[index]
                                Button(action.title) {
                                    action.action()
                                }
                                .pdsButton(
                                    variant: action.isPrimary ? .primary : .secondary,
                                    context: .surface,
                                    size: .small
                                )
                            }
                        }
                        .padding(.top, Spacing.xxs)
                    }
                }
            }
            .padding(.horizontal, Spacing.md)
            .padding(.vertical, Spacing.sm)
            .background(Colors.backgroundSurface)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(spokenMessage), \(timestamp)")
        .accessibilityValue(isRead ? "" : "Unread")
    }
    
    private var actorWithBadge: some View {
        ZStack(alignment: .bottomTrailing) {
            Button(action: { onActorTap?() }) {
                PDSAvatar(
                    url: actorURL,
                    fallbackInitials: actorInitials ?? String(actorName.prefix(2)),
                    size: .medium
                )
            }
            .buttonStyle(.plain)
            .accessibilityLabel(actorName)
            
            // Notification type badge
            Circle()
                .fill(type.color)
                .frame(width: 20, height: 20)
                .overlay(
                    Image(systemName: type.icon)
                        .resizable()
                        .scaledToFit()
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(width: 10, height: 10)
                )
                .overlay(
                    Circle()
                        .stroke(badgeBorderColor, lineWidth: 2)
                )
                .offset(x: 4, y: 4)
        }
    }
    
    private var attributedMessage: AttributedString {
        var result = AttributedString(message)
        
        // Bold the actor name if it appears at the start
        if message.hasPrefix(actorName) {
            if let range = result.range(of: actorName) {
                result[range].font = Typography.body4Link.font
            }
        }
        
        return result
    }
}

// MARK: - Notification Action

public struct PDSNotificationAction {
    public let title: String
    public let isPrimary: Bool
    public let action: () -> Void
    
    public init(title: String, isPrimary: Bool = false, action: @escaping () -> Void) {
        self.title = title
        self.isPrimary = isPrimary
        self.action = action
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSNotificationCellPreview: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                PDSNotificationCell(
                    type: .like,
                    actorName: "John Doe",
                    actorInitials: "JD",
                    message: "John Doe liked your photo.",
                    timestamp: "2h"
                )
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                PDSNotificationCell(
                    type: .comment,
                    actorName: "Jane Smith",
                    actorInitials: "JS",
                    message: "Jane Smith commented on your post: \"This is amazing!\"",
                    timestamp: "1h",
                    isRead: true
                )
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                PDSNotificationCell(
                    type: .follow,
                    actorName: "Alex Chen",
                    actorInitials: "AC",
                    message: "Alex Chen started following you.",
                    timestamp: "30m"
                )
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                PDSNotificationCell(
                    type: .followRequest,
                    actorName: "Sarah Wilson",
                    actorInitials: "SW",
                    message: "Sarah Wilson requested to follow you.",
                    timestamp: "5m",
                    actionButtons: [
                        PDSNotificationAction(title: "Accept", isPrimary: true, action: {}),
                        PDSNotificationAction(title: "Decline", action: {})
                    ]
                )
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                PDSNotificationCell(
                    type: .birthday,
                    actorName: "Mike Johnson",
                    actorInitials: "MJ",
                    message: "It's Mike Johnson's birthday today!",
                    timestamp: "Today"
                )
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                PDSNotificationCell(
                    type: .mention,
                    actorName: "Emily Brown",
                    actorInitials: "EB",
                    message: "Emily Brown mentioned you in a comment.",
                    timestamp: "3h",
                    isRead: true
                )
            }
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview("PDSNotificationCell") {
    PDSNotificationCellPreview()
}

