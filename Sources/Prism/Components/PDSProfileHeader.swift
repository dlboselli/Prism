//
//  PDSProfileHeader.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  A profile page header: avatar, name with verification, username,
//  bio, stat row, and optional primary/secondary actions.
//
//  Usage:
//  ```swift
//  PDSProfileHeader(
//      name: "Sarah Chen",
//      username: "sarahchen",
//      stats: [(value: "48", label: "Posts"), (value: "12.5K", label: "Followers")],
//      primaryActionTitle: "Follow",
//      onPrimaryAction: { }
//  )
//  ```
//

import SwiftUI

public struct PDSProfileHeader: View {
    public let name: String
    public let username: String
    public let initials: String?
    public let image: String?
    public let bio: String?
    public let isVerified: Bool
    public let stats: [(value: String, label: String)]
    public let primaryActionTitle: String?
    public let secondaryActionTitle: String?
    public let onPrimaryAction: (() -> Void)?
    public let onSecondaryAction: (() -> Void)?

    public init(
        name: String,
        username: String,
        initials: String? = nil,
        image: String? = nil,
        bio: String? = nil,
        isVerified: Bool = false,
        stats: [(value: String, label: String)] = [],
        primaryActionTitle: String? = nil,
        secondaryActionTitle: String? = nil,
        onPrimaryAction: (() -> Void)? = nil,
        onSecondaryAction: (() -> Void)? = nil
    ) {
        self.name = name
        self.username = username
        self.initials = initials
        self.image = image
        self.bio = bio
        self.isVerified = isVerified
        self.stats = stats
        self.primaryActionTitle = primaryActionTitle
        self.secondaryActionTitle = secondaryActionTitle
        self.onPrimaryAction = onPrimaryAction
        self.onSecondaryAction = onSecondaryAction
    }

    public var body: some View {
        VStack(spacing: Spacing.md) {
            HStack(alignment: .center, spacing: Spacing.mdPlus) {
                avatar

                HStack(spacing: 0) {
                    ForEach(0..<stats.count, id: \.self) { index in
                        PDSStatTile(value: stats[index].value, label: stats[index].label)
                            .frame(maxWidth: .infinity)
                    }
                }
            }

            VStack(alignment: .leading, spacing: Spacing.xxxs) {
                HStack(spacing: Spacing.xxs) {
                    Text(name)
                        .typography(Typography.headline3Emphasized)
                        .foregroundColor(Colors.textPrimary)

                    if isVerified {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: IconSize.small))
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(.white, Colors.accent)
                            .accessibilityLabel("Verified")
                    }
                }

                Text("@\(username)")
                    .typography(Typography.caption1)
                    .foregroundColor(Colors.textSecondary)

                if let bio = bio {
                    Text(bio)
                        .typography(Typography.body3)
                        .foregroundColor(Colors.textPrimary)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.top, Spacing.xxsPlus)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            if primaryActionTitle != nil || secondaryActionTitle != nil {
                HStack(spacing: Spacing.xs) {
                    if let primaryActionTitle = primaryActionTitle {
                        Button(primaryActionTitle) { onPrimaryAction?() }
                            .pdsButton(variant: .primary, size: .small, width: .fullWidth)
                    }

                    if let secondaryActionTitle = secondaryActionTitle {
                        Button(secondaryActionTitle) { onSecondaryAction?() }
                            .pdsButton(variant: .secondary, size: .small, width: .fullWidth)
                    }
                }
            }
        }
        .padding(Spacing.md)
    }

    @ViewBuilder
    private var avatar: some View {
        if let image = image {
            PDSAvatar(image: image, size: .xLarge)
        } else {
            PDSAvatar(initials: initials ?? String(name.prefix(2)), size: .xLarge)
        }
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSProfileHeaderPreview: View {
    var body: some View {
        VStack {
            PDSProfileHeader(
                name: "Sarah Chen",
                username: "sarahchen",
                initials: "SC",
                bio: "Product designer. Coffee enthusiast.",
                isVerified: true,
                stats: [
                    (value: "48", label: "Posts"),
                    (value: "12.5K", label: "Followers"),
                    (value: "892", label: "Following")
                ],
                primaryActionTitle: "Follow",
                secondaryActionTitle: "Message"
            )
            Spacer()
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview {
    PDSProfileHeaderPreview()
}
