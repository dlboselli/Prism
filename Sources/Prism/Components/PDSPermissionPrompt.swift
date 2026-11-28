//
//  PDSPermissionPrompt.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  A permission-priming card shown before triggering a system
//  permission dialog: icon, explanation, allow and defer actions.
//
//  Usage:
//  ```swift
//  PDSPermissionPrompt(
//      icon: "location.fill",
//      title: "See what's nearby",
//      message: "Prism uses your location to show places around you.",
//      allowTitle: "Allow location",
//      onAllow: { },
//      onDismiss: { }
//  )
//  ```
//

import SwiftUI

public struct PDSPermissionPrompt: View {
    public let icon: String
    public let title: String
    public let message: String
    public let allowTitle: String
    public let dismissTitle: String
    public let onAllow: (() -> Void)?
    public let onDismiss: (() -> Void)?

    public init(
        icon: String,
        title: String,
        message: String,
        allowTitle: String = "Allow",
        dismissTitle: String = "Not now",
        onAllow: (() -> Void)? = nil,
        onDismiss: (() -> Void)? = nil
    ) {
        self.icon = icon
        self.title = title
        self.message = message
        self.allowTitle = allowTitle
        self.dismissTitle = dismissTitle
        self.onAllow = onAllow
        self.onDismiss = onDismiss
    }

    public var body: some View {
        VStack(spacing: Spacing.md) {
            ZStack {
                Circle()
                    .fill(Colors.accentSubtle)
                    .frame(width: 56, height: 56)

                Image(systemName: icon)
                    .font(.system(size: IconSize.xLarge, weight: .medium))
                    .foregroundColor(Colors.accent)
            }
            .accessibilityHidden(true)

            VStack(spacing: Spacing.xxs) {
                Text(title)
                    .typography(Typography.headline3Emphasized)
                    .foregroundColor(Colors.textPrimary)
                    .multilineTextAlignment(.center)

                Text(message)
                    .typography(Typography.body3)
                    .foregroundColor(Colors.textSecondary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .accessibilityElement(children: .combine)

            VStack(spacing: Spacing.xs) {
                Button(allowTitle) { onAllow?() }
                    .pdsButton(variant: .primary, width: .fullWidth)

                Button(dismissTitle) { onDismiss?() }
                    .pdsButton(variant: .secondary, width: .fullWidth)
            }
        }
        .padding(Spacing.lg)
        .background(Colors.backgroundCard)
        .clipShape(RoundedRectangle(cornerRadius: CornerRadius.cardLarge))
        .shadow(Shadows.floating)
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSPermissionPromptPreview: View {
    var body: some View {
        PDSPermissionPrompt(
            icon: "location.fill",
            title: "See what's nearby",
            message: "Prism uses your location to show places and friends around you. You can change this anytime in Settings.",
            allowTitle: "Allow location",
            onAllow: { },
            onDismiss: { }
        )
        .padding(Spacing.lg)
        .frame(maxHeight: .infinity)
        .background(Colors.backgroundCanvas)
    }
}

#Preview {
    PDSPermissionPromptPreview()
}
