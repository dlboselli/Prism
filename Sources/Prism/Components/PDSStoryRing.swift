//
//  PDSStoryRing.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  A story avatar with an accent ring for unviewed stories and a
//  muted ring once viewed, with an optional name label below.
//
//  Usage:
//  ```swift
//  PDSStoryRing(initials: "SC", name: "Sarah", isViewed: false, onTap: { })
//  ```
//

import SwiftUI

public struct PDSStoryRing: View {
    public let initials: String?
    public let image: String?
    public let name: String?
    public let isViewed: Bool
    public let size: PDSAvatarSize
    public let onTap: (() -> Void)?

    public init(
        initials: String? = nil,
        image: String? = nil,
        name: String? = nil,
        isViewed: Bool = false,
        size: PDSAvatarSize = .large,
        onTap: (() -> Void)? = nil
    ) {
        self.initials = initials
        self.image = image
        self.name = name
        self.isViewed = isViewed
        self.size = size
        self.onTap = onTap
    }

    private var ringColor: Color {
        isViewed ? Colors.separator : Colors.accent
    }

    public var body: some View {
        Button(action: { onTap?() }) {
            VStack(spacing: Spacing.xxsPlus) {
                avatar
                    .padding(3)
                    .overlay(
                        Circle()
                            .strokeBorder(ringColor, lineWidth: 2)
                    )

                if let name = name {
                    Text(name)
                        .typography(Typography.caption2)
                        .foregroundColor(Colors.textPrimary)
                        .lineLimit(1)
                }
            }
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(name ?? "Story"), \(isViewed ? "viewed" : "new") story")
        .accessibilityAddTraits(.isButton)
    }

    @ViewBuilder
    private var avatar: some View {
        if let image = image {
            PDSAvatar(image: image, size: size)
        } else {
            PDSAvatar(initials: initials ?? "?", size: size)
        }
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSStoryRingPreview: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Spacing.md) {
                PDSStoryRing(initials: "SC", name: "Sarah", isViewed: false)
                PDSStoryRing(initials: "MJ", name: "Marcus", isViewed: false)
                PDSStoryRing(initials: "ER", name: "Emily", isViewed: true)
                PDSStoryRing(initials: "DP", name: "David", isViewed: true)
            }
            .padding(Spacing.mdPlus)
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview {
    PDSStoryRingPreview()
}
