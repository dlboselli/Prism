//
//  PDSBadge.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  Badge components for displaying status indicators, counts, and labels.
//  Supports multiple variants, sizes, and optional icons.
//
//  Usage:
//  ```swift
//  // Status badge
//  PDSBadge("Active", variant: .positive)
//
//  // Count badge
//  PDSBadge.count(5)
//
//  // Badge with icon
//  PDSBadge("Verified", icon: "checkmark.seal.fill", variant: .accent)
//
//  // Dot indicator
//  PDSBadge.dot(variant: .negative)
//  ```
//

import SwiftUI

// MARK: - Badge Variant

public enum PDSBadgeVariant {
    case neutral
    case accent
    case positive
    case negative
    case warning
    
    public var backgroundColor: Color {
        switch self {
        case .neutral: return Colors.backgroundSubtle
        case .accent: return Colors.accentSubtle
        case .positive: return Colors.positiveSubtle
        case .negative: return Colors.negativeSubtle
        case .warning: return Colors.warningSubtle
        }
    }
    
    public var foregroundColor: Color {
        switch self {
        case .neutral: return Colors.textSecondary
        case .accent: return Colors.accent
        case .positive: return Colors.positive
        case .negative: return Colors.negative
        case .warning: return Colors.warning
        }
    }
    
    public var solidBackgroundColor: Color {
        switch self {
        case .neutral: return Colors.backgroundSubtle
        case .accent: return Colors.accent
        case .positive: return Colors.positive
        case .negative: return Colors.negative
        case .warning: return Colors.warning
        }
    }
    
    public var solidForegroundColor: Color {
        switch self {
        case .neutral: return Colors.textSecondary  // Dark text on light gray background
        case .accent, .positive, .negative, .warning: return .white
        }
    }
}

// MARK: - Badge Size

public enum PDSBadgeSize {
    case small
    case medium
    case large
    
    public var font: Typography.Style {
        switch self {
        case .small: return Typography.caption1Emphasized   // 13pt semibold
        case .medium: return Typography.caption1Emphasized  // 13pt semibold
        case .large: return Typography.button2 // 15pt semibold
        }
    }
    
    public var iconSize: CGFloat {
        switch self {
        case .small: return 10
        case .medium: return 12
        case .large: return 14
        }
    }
    
    public var horizontalPadding: CGFloat {
        switch self {
        case .small: return 6
        case .medium: return 8
        case .large: return 10
        }
    }
    
    public var verticalPadding: CGFloat {
        switch self {
        case .small: return 2
        case .medium: return 4
        case .large: return 6
        }
    }
    
    public var dotSize: CGFloat {
        switch self {
        case .small: return 6
        case .medium: return 8
        case .large: return 10
        }
    }
}

// MARK: - PDSBadge

public struct PDSBadge: View {
    public let text: String?
    public let icon: String?
    public let variant: PDSBadgeVariant
    public let size: PDSBadgeSize
    public let isSolid: Bool
    
    public init(
        _ text: String,
        icon: String? = nil,
        variant: PDSBadgeVariant = .neutral,
        size: PDSBadgeSize = .medium,
        isSolid: Bool = false
    ) {
        self.text = text
        self.icon = icon
        self.variant = variant
        self.size = size
        self.isSolid = isSolid
    }
    
    private init(
        text: String?,
        icon: String?,
        variant: PDSBadgeVariant,
        size: PDSBadgeSize,
        isSolid: Bool
    ) {
        self.text = text
        self.icon = icon
        self.variant = variant
        self.size = size
        self.isSolid = isSolid
    }
    
    public var body: some View {
        HStack(spacing: Spacing.xxs) {
            if let icon = icon {
                Image(systemName: icon)
                    .font(.system(size: size.iconSize, weight: .medium))
            }
            
            if let text = text {
                Text(text)
                    .typography(size.font)
                    .lineLimit(1)
            }
        }
        .foregroundColor(isSolid ? variant.solidForegroundColor : variant.foregroundColor)
        .padding(.horizontal, size.horizontalPadding)
        .padding(.vertical, size.verticalPadding)
        .background(isSolid ? variant.solidBackgroundColor : variant.backgroundColor)
        .clipShape(Capsule())
        .accessibilityElement(children: .combine)
    }
    
    // MARK: - Static Factories
    
    /// Count badge (e.g., notification count)
    public static func count(_ count: Int, max: Int = 99, variant: PDSBadgeVariant = .negative, size: PDSBadgeSize = .small) -> PDSBadge {
        let displayText = count > max ? "\(max)+" : "\(count)"
        return PDSBadge(text: displayText, icon: nil, variant: variant, size: size, isSolid: true)
    }
    
    /// Dot indicator (no text)
    public static func dot(variant: PDSBadgeVariant = .negative, size: PDSBadgeSize = .medium) -> some View {
        Circle()
            .fill(variant.solidBackgroundColor)
            .frame(width: size.dotSize, height: size.dotSize)
    }
    
    /// Icon-only badge
    public static func icon(_ systemName: String, variant: PDSBadgeVariant = .neutral, size: PDSBadgeSize = .medium, isSolid: Bool = false) -> PDSBadge {
        PDSBadge(text: nil, icon: systemName, variant: variant, size: size, isSolid: isSolid)
    }
}

// MARK: - PDSStatusBadge

/// A pre-configured badge for common status states
public struct PDSStatusBadge: View {
    public enum Status {
        case active
        case inactive
        case pending
        case success
        case error
        case warning
        
        public var text: String {
            switch self {
            case .active: return "Active"
            case .inactive: return "Inactive"
            case .pending: return "Pending"
            case .success: return "Success"
            case .error: return "Error"
            case .warning: return "Warning"
            }
        }
        
        public var variant: PDSBadgeVariant {
            switch self {
            case .active, .success: return .positive
            case .inactive: return .neutral
            case .pending: return .accent
            case .error: return .negative
            case .warning: return .warning
            }
        }
        
        public var icon: String? {
            switch self {
            case .active: return "checkmark.circle.fill"
            case .inactive: return "minus.circle.fill"
            case .pending: return "clock.fill"
            case .success: return "checkmark.circle.fill"
            case .error: return "xmark.circle.fill"
            case .warning: return "exclamationmark.triangle.fill"
            }
        }
    }
    
    public let status: Status
    public let showIcon: Bool
    public let size: PDSBadgeSize
    
    public init(_ status: Status, showIcon: Bool = true, size: PDSBadgeSize = .medium) {
        self.status = status
        self.showIcon = showIcon
        self.size = size
    }
    
    public var body: some View {
        PDSBadge(
            status.text,
            icon: showIcon ? status.icon : nil,
            variant: status.variant,
            size: size
        )
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSBadgePreview: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                // Variants
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text("Variants")
                        .typography(PDSTextScale.content.headline)
                
                    HStack(spacing: Spacing.xs) {
                        PDSBadge("Neutral", variant: .neutral)
                        PDSBadge("Accent", variant: .accent)
                        PDSBadge("Positive", variant: .positive)
                        PDSBadge("Negative", variant: .negative)
                        PDSBadge("Warning", variant: .warning)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Solid variants
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text("Solid Variants")
                        .typography(PDSTextScale.content.headline)
                
                    HStack(spacing: Spacing.xs) {
                        PDSBadge("Neutral", variant: .neutral, isSolid: true)
                        PDSBadge("Accent", variant: .accent, isSolid: true)
                        PDSBadge("Positive", variant: .positive, isSolid: true)
                        PDSBadge("Negative", variant: .negative, isSolid: true)
                        PDSBadge("Warning", variant: .warning, isSolid: true)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Sizes
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text("Sizes")
                        .typography(PDSTextScale.content.headline)
                
                    HStack(spacing: Spacing.xs) {
                        PDSBadge("Small", variant: .accent, size: .small)
                        PDSBadge("Medium", variant: .accent, size: .medium)
                        PDSBadge("Large", variant: .accent, size: .large)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // With icons
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text("With Icons")
                        .typography(PDSTextScale.content.headline)
                
                    HStack(spacing: Spacing.xs) {
                        PDSBadge("Verified", icon: "checkmark.seal.fill", variant: .accent)
                        PDSBadge("New", icon: "sparkles", variant: .positive)
                        PDSBadge("Urgent", icon: "exclamationmark.triangle.fill", variant: .negative)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Count badges
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text("Count Badges")
                        .typography(PDSTextScale.content.headline)
                
                    HStack(spacing: Spacing.sm) {
                        PDSBadge.count(3)
                        PDSBadge.count(12)
                        PDSBadge.count(99)
                        PDSBadge.count(150)
                        PDSBadge.count(5, variant: .accent)
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Dot indicators
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text("Dot Indicators")
                        .typography(PDSTextScale.content.headline)
                
                    HStack(spacing: Spacing.md) {
                        HStack(spacing: Spacing.xxs) {
                            PDSBadge.dot(variant: .positive)
                            Text("Online")
                                .typography(Typography.body3)
                        }
                    
                        HStack(spacing: Spacing.xxs) {
                            PDSBadge.dot(variant: .warning)
                            Text("Away")
                                .typography(Typography.body3)
                        }
                    
                        HStack(spacing: Spacing.xxs) {
                            PDSBadge.dot(variant: .neutral)
                            Text("Offline")
                                .typography(Typography.body3)
                        }
                    }
                }
            
                Rectangle()
                    .fill(Colors.separator)
                    .frame(height: 1)
            
                // Status badges
                VStack(alignment: .leading, spacing: Spacing.sm) {
                    Text("Status Badges")
                        .typography(PDSTextScale.content.headline)
                
                    HStack(spacing: Spacing.xs) {
                        PDSStatusBadge(.active)
                        PDSStatusBadge(.pending)
                        PDSStatusBadge(.inactive)
                    }
                
                    HStack(spacing: Spacing.xs) {
                        PDSStatusBadge(.success)
                        PDSStatusBadge(.warning)
                        PDSStatusBadge(.error)
                    }
                }
            }
            .padding(Spacing.mdPlus)
        }
        .background(Colors.backgroundSurface)
    }
}

#Preview("PDSBadge") {
    PDSBadgePreview()
}

