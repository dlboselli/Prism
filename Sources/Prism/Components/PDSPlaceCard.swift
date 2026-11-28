//
//  PDSPlaceCard.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  A card for a map place: a small non-interactive map thumbnail,
//  name, subtitle, and optional distance. Pairs with PDSMap.
//
//  Usage:
//  ```swift
//  PDSPlaceCard(name: "Coit Tower", subtitle: "Landmark", distance: "1.2 mi", latitude: 37.8024, longitude: -122.4058, onTap: { })
//  ```
//

import SwiftUI

public struct PDSPlaceCard: View {
    public let name: String
    public let subtitle: String?
    public let distance: String?
    public let latitude: Double
    public let longitude: Double
    public let onTap: (() -> Void)?

    public init(
        name: String,
        subtitle: String? = nil,
        distance: String? = nil,
        latitude: Double,
        longitude: Double,
        onTap: (() -> Void)? = nil
    ) {
        self.name = name
        self.subtitle = subtitle
        self.distance = distance
        self.latitude = latitude
        self.longitude = longitude
        self.onTap = onTap
    }

    public var body: some View {
        Button(action: { onTap?() }) {
            HStack(spacing: Spacing.sm) {
                PDSMap(
                    latitude: latitude,
                    longitude: longitude,
                    span: 0.008,
                    interactionModes: [],
                    cornerRadius: CornerRadius.mediaSmall
                )
                .frame(width: 64, height: 64)
                .allowsHitTesting(false)

                VStack(alignment: .leading, spacing: Spacing.xxxs) {
                    Text(name)
                        .typography(Typography.headline4)
                        .foregroundColor(Colors.textPrimary)
                        .lineLimit(1)

                    if let subtitle = subtitle {
                        Text(subtitle)
                            .typography(Typography.caption1)
                            .foregroundColor(Colors.textSecondary)
                            .lineLimit(1)
                    }

                    if let distance = distance {
                        Text(distance)
                            .typography(Typography.caption2)
                            .foregroundColor(Colors.textSecondary)
                    }
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: IconSize.small, weight: .semibold))
                    .foregroundColor(Colors.iconSecondary)
            }
            .padding(Spacing.sm)
            .background(Colors.backgroundCard)
            .clipShape(RoundedRectangle(cornerRadius: CornerRadius.card))
            .shadow(Shadows.raised)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSPlaceCardPreview: View {
    var body: some View {
        VStack(spacing: Spacing.sm) {
            PDSPlaceCard(name: "Ferry Building", subtitle: "Marketplace", distance: "1.2 mi", latitude: 37.7955, longitude: -122.3937, onTap: { })
            PDSPlaceCard(name: "Coit Tower", subtitle: "Landmark", latitude: 37.8024, longitude: -122.4058, onTap: { })
        }
        .padding(Spacing.mdPlus)
        .background(Colors.backgroundCanvas)
    }
}

#Preview {
    PDSPlaceCardPreview()
}
