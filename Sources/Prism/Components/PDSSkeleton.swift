//
//  PDSSkeleton.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  Skeleton loading placeholders. Shapes use the skeleton
//  radius tokens and pulse with a Motion token; the pulse is disabled
//  when Reduce Motion is on.
//
//  Usage:
//  ```swift
//  PDSSkeleton(.circle)
//      .frame(width: 40, height: 40)
//
//  PDSSkeleton(.rect(CornerRadius.skeletonMedium))
//      .frame(height: 180)
//
//  PDSSkeletonTextLines(lines: 3)
//  ```
//

import SwiftUI

// MARK: - Skeleton Shape

public enum PDSSkeletonShape {
    case rect(CGFloat)
    case circle

    public static let rect = PDSSkeletonShape.rect(CornerRadius.skeletonMedium)
}

// MARK: - PDSSkeleton

public struct PDSSkeleton: View {
    public let shape: PDSSkeletonShape

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var pulsing = false

    public init(_ shape: PDSSkeletonShape = .rect) {
        self.shape = shape
    }

    public var body: some View {
        fill
            .opacity(pulsing ? 0.45 : 1.0)
            .onAppear {
                guard !reduceMotion else { return }
                withAnimation(.easeInOut(duration: Motion.deliberateDuration).repeatForever(autoreverses: true)) {
                    pulsing = true
                }
            }
            .accessibilityLabel("Loading")
    }

    @ViewBuilder
    private var fill: some View {
        switch shape {
        case .rect(let radius):
            RoundedRectangle(cornerRadius: radius)
                .fill(Colors.backgroundSubtle)
        case .circle:
            Circle()
                .fill(Colors.backgroundSubtle)
        }
    }
}

// MARK: - Text Lines

/// A stack of text-shaped skeleton lines, the last one shortened
public struct PDSSkeletonTextLines: View {
    public let lines: Int

    public init(lines: Int = 3) {
        self.lines = max(1, lines)
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xs) {
            ForEach(0..<lines, id: \.self) { index in
                PDSSkeleton(.rect(CornerRadius.skeletonXSmall))
                    .frame(height: 12)
                    .frame(maxWidth: .infinity)
                    .padding(.trailing, index == lines - 1 ? 80 : 0)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Loading")
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSSkeletonPreview: View {
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.lg) {
            HStack(spacing: Spacing.sm) {
                PDSSkeleton(.circle)
                    .frame(width: 40, height: 40)

                PDSSkeletonTextLines(lines: 2)
            }

            PDSSkeleton(.rect(CornerRadius.skeletonLarge))
                .frame(height: 180)

            PDSSkeletonTextLines(lines: 3)
        }
        .padding(Spacing.mdPlus)
        .background(Colors.backgroundSurface)
    }
}

#Preview {
    PDSSkeletonPreview()
}
