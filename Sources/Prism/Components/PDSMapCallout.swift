//
//  PDSMapCallout.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  A compact callout bubble for map annotations: title, optional
//  subtitle, and a pointer. Use inside a MapKit Annotation.
//
//  Usage:
//  ```swift
//  Annotation("", coordinate: coordinate) {
//      PDSMapCallout(title: "Ferry Building", subtitle: "0.4 mi", onTap: { })
//  }
//  ```
//

import SwiftUI

public struct PDSMapCallout: View {
    public let title: String
    public let subtitle: String?
    public let onTap: (() -> Void)?

    public init(title: String, subtitle: String? = nil, onTap: (() -> Void)? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.onTap = onTap
    }

    public var body: some View {
        Button(action: { onTap?() }) {
            VStack(spacing: 1) {
                Text(title)
                    .typography(Typography.headline4)
                    .foregroundColor(Colors.textPrimary)
                    .lineLimit(1)

                if let subtitle = subtitle {
                    Text(subtitle)
                        .typography(Typography.caption2)
                        .foregroundColor(Colors.textSecondary)
                        .lineLimit(1)
                }
            }
            .padding(.horizontal, Spacing.sm)
            .padding(.vertical, Spacing.xs)
            .padding(.bottom, CalloutShape.pointerHeight)
            .pdsGlass(
                in: CalloutShape(cornerRadius: CornerRadius.medium),
                interactive: onTap != nil
            )
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
    }
}

// MARK: - Shape

/// A rounded bubble with a pointer under its center, drawn as one outline so the glass covers both.
private struct CalloutShape: Shape {
    static let pointerWidth: CGFloat = 14
    static let pointerHeight: CGFloat = 7

    let cornerRadius: CGFloat

    func path(in rect: CGRect) -> Path {
        let bubble = CGRect(
            x: rect.minX,
            y: rect.minY,
            width: rect.width,
            height: rect.height - Self.pointerHeight
        )
        var path = Path(roundedRect: bubble, cornerRadius: cornerRadius, style: .continuous)
        var pointer = Path()
        pointer.move(to: CGPoint(x: bubble.midX - Self.pointerWidth / 2, y: bubble.maxY))
        pointer.addLine(to: CGPoint(x: bubble.midX + Self.pointerWidth / 2, y: bubble.maxY))
        pointer.addLine(to: CGPoint(x: bubble.midX, y: rect.maxY))
        pointer.closeSubpath()
        path.addPath(pointer)
        return path
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSMapCalloutPreview: View {
    var body: some View {
        VStack(spacing: Spacing.lg) {
            PDSMapCallout(title: "Ferry Building", subtitle: "0.4 mi away", onTap: { })
            PDSMapCallout(title: "Coit Tower")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Colors.backgroundCanvas)
    }
}

#Preview {
    PDSMapCalloutPreview()
}
