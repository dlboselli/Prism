//
//  CornerRadius.swift
//  Prism
//
//  Created by David Boselli on 11/22/25.
//

import SwiftUI

/// Prism Design System Corner Radii
public struct CornerRadius {
    
    // MARK: - Base Scale
    
    public static let square: CGFloat = 0
    public static let xxSmall: CGFloat = 2
    public static let xSmall: CGFloat = 4
    public static let small: CGFloat = 6
    public static let medium: CGFloat = 8
    public static let large: CGFloat = 12
    public static let xLarge: CGFloat = 16
    public static let xxLarge: CGFloat = 24
    public static let pill: CGFloat = 255  // Larger than any control; clamps to a capsule
    
    // MARK: - Components
    
    // Actions & Buttons
    public static let action: CGFloat = small
    public static let button: CGFloat = medium
    
    // Cards & Containers
    public static let card: CGFloat = large
    public static let cardLarge: CGFloat = xLarge
    public static let cardSmall: CGFloat = large
    public static let dialog: CGFloat = large
    public static let bottomSheet: CGFloat = 20
    public static let tooltip: CGFloat = large
    public static let bubble: CGFloat = xLarge
    
    // Media
    public static let media: CGFloat = large
    public static let mediaLarge: CGFloat = xLarge
    public static let mediaSmall: CGFloat = large
    
    // Inputs & Controls
    public static let inputField: CGFloat = large
    public static let inputBar: CGFloat = pill
    public static let selectionControl: CGFloat = xSmall
    public static let selectionControlLarge: CGFloat = pill
    public static let checkbox: CGFloat = xSmall
    public static let handle: CGFloat = pill
    public static let progress: CGFloat = pill
    
    // Chips & Badges
    public static let chip: CGFloat = pill
    public static let badge: CGFloat = pill
    
    // Lists & Grids
    
    // Glimmer (Loading)
    public static let skeleton: CGFloat = square
    public static let skeletonXSmall: CGFloat = xSmall
    public static let skeletonSmall: CGFloat = small
    public static let skeletonMedium: CGFloat = medium
    public static let skeletonLarge: CGFloat = large
    public static let skeletonXLarge: CGFloat = xLarge
    
    // Pressed States
}

// MARK: - View Extension

extension View {
    public func cornerRadius(_ radius: CGFloat) -> some View {
        clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
    }
}

// MARK: - RoundedRectangle Convenience

extension RoundedRectangle {
    public static func pds(_ radius: CGFloat) -> RoundedRectangle {
        RoundedRectangle(cornerRadius: radius, style: .continuous)
    }
}
