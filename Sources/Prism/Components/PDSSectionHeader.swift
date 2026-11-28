//
//  PDSSectionHeader.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  A list section header with an optional trailing action,
//  for grouping feed and list content ("Today", "This week").
//
//  Usage:
//  ```swift
//  PDSSectionHeader("Today")
//  PDSSectionHeader("Suggested for you", actionTitle: "See all") { }
//  ```
//

import SwiftUI

public struct PDSSectionHeader: View {
    public let title: String
    public let actionTitle: String?
    public let action: (() -> Void)?

    public init(_ title: String, actionTitle: String? = nil, action: (() -> Void)? = nil) {
        self.title = title
        self.actionTitle = actionTitle
        self.action = action
    }

    public var body: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(title)
                .typography(Typography.headline4Emphasized)
                .foregroundColor(Colors.textPrimary)
                .accessibilityAddTraits(.isHeader)

            Spacer()

            if let actionTitle = actionTitle {
                Button(actionTitle) { action?() }
                    .typography(Typography.caption1Emphasized)
                    .foregroundColor(Colors.textAccent)
            }
        }
        .padding(.horizontal, Spacing.md)
        .padding(.vertical, Spacing.xs)
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSSectionHeaderPreview: View {
    var body: some View {
        VStack(spacing: 0) {
            PDSSectionHeader("Today")
            PDSSectionHeader("Suggested for you", actionTitle: "See all") { }
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview {
    PDSSectionHeaderPreview()
}
