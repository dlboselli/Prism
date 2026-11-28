//
//  PDSEmptyState.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  A centered empty-state layout with icon, title, message,
//  and an optional call-to-action button.
//
//  Usage:
//  ```swift
//  PDSEmptyState(
//      icon: "bell",
//      title: "No activity yet",
//      message: "When people interact with you, it shows up here.",
//      actionTitle: "Find friends",
//      action: { }
//  )
//  ```
//

import SwiftUI

public struct PDSEmptyState: View {
    public let icon: String
    public let title: String
    public let message: String?
    public let actionTitle: String?
    public let action: (() -> Void)?

    public init(
        icon: String,
        title: String,
        message: String? = nil,
        actionTitle: String? = nil,
        action: (() -> Void)? = nil
    ) {
        self.icon = icon
        self.title = title
        self.message = message
        self.actionTitle = actionTitle
        self.action = action
    }

    public var body: some View {
        VStack(spacing: Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: IconSize.display, weight: .light))
                .foregroundStyle(Colors.iconSecondary)
                .frame(width: 64, height: 64)
                .accessibilityHidden(true)

            VStack(spacing: Spacing.xxs) {
                Text(title)
                    .typography(Typography.headline2Emphasized)
                    .foregroundColor(Colors.textPrimary)

                if let message = message {
                    Text(message)
                        .typography(Typography.body3)
                        .foregroundColor(Colors.textSecondary)
                        .multilineTextAlignment(.center)
                }
            }
            .accessibilityElement(children: .combine)

            if let actionTitle = actionTitle {
                Button(actionTitle) { action?() }
                    .pdsButton(variant: .primarySubtle, size: .medium)
                    .padding(.top, Spacing.xxs)
            }
        }
        .padding(.horizontal, Spacing.xl)
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSEmptyStatePreview: View {
    var body: some View {
        VStack(spacing: Spacing.xxl) {
            PDSEmptyState(
                icon: "bell",
                title: "No activity yet",
                message: "When people interact with you, it shows up here.",
                actionTitle: "Find friends",
                action: { }
            )

            PDSEmptyState(
                icon: "magnifyingglass",
                title: "No results"
            )
        }
        .frame(maxHeight: .infinity)
        .background(Colors.backgroundSurface)
    }
}

#Preview {
    PDSEmptyStatePreview()
}
