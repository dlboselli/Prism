//
//  ActivityTabView.swift
//  Prism
//
//  Activity feed built from PDSNotificationCell and sample data.
//

import Prism
import SwiftUI

struct ActivityTabView: View {
    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 0) {
                ForEach(sampleNotifications) { notification in
                    PDSNotificationCell(
                        type: notification.type.pdsType,
                        actorName: notification.actor.name,
                        actorInitials: initials(for: notification.actor.name),
                        message: "\(notification.actor.name) \(notification.message)",
                        timestamp: relativeTimeString(from: notification.timestamp),
                        isRead: notification.isRead,
                        actionButtons: notification.type == .followRequest ? [
                            PDSNotificationAction(title: "Accept", isPrimary: true) { },
                            PDSNotificationAction(title: "Decline") { }
                        ] : nil
                    )
                }
            }
        }
        .pdsSurfaceBackground()
    }

    private func initials(for name: String) -> String {
        name.split(separator: " ").prefix(2).compactMap(\.first).map(String.init).joined()
    }
}

private extension NotificationType {
    var pdsType: PDSNotificationType {
        switch self {
        case .like: return .like
        case .comment: return .comment
        case .follow: return .follow
        case .mention: return .mention
        case .share: return .share
        case .followRequest: return .followRequest
        case .invite: return .invite
        case .birthday: return .birthday
        case .reminder: return .reminder
        }
    }
}

#Preview {
    NavigationStack {
        ActivityTabView()
    }
}
