//
//  Shadows.swift
//  Prism
//
//  Created by David Boselli on 11/22/25.
//

import SwiftUI

/// Prism Design System Shadows
public struct Shadows {
    
    // MARK: - Style
    
    public struct Style {
        public let color: Color
        public let radius: CGFloat
        public let x: CGFloat
        public let y: CGFloat

        public init(
            color: Color,
            radius: CGFloat,
            x: CGFloat,
            y: CGFloat
        ) {
            self.color = color
            self.radius = radius
            self.x = x
            self.y = y
        }
        
        public func apply(to view: some View) -> some View {
            view.shadow(color: color, radius: radius, x: x, y: y)
        }
    }
    
    public struct MultiStyle {
        public let shadows: [Style]

        public init(shadows: [Style]) {
            self.shadows = shadows
        }
        
        public func apply(to view: some View) -> AnyView {
            shadows.reduce(AnyView(view)) { result, shadow in
                AnyView(result.shadow(color: shadow.color, radius: shadow.radius, x: shadow.x, y: shadow.y))
            }
        }
    }
    
    // MARK: - Shadows
    
    /// Persistent UI (tab bars, sticky headers)
    public static let pinned = MultiStyle(shadows: [
        Style(color: Colors.blackAlpha05, radius: 0, x: 0, y: -1),
        Style(color: Colors.blackAlpha10, radius: 8, x: 0, y: -1)
    ])
    
    /// UI Emphasis (cards, buttons, floating components)
    public static let raised = Style(color: Colors.blackAlpha10, radius: 16, x: 0, y: 2)
    
    /// Responsive UI (dialogs, sheets, popovers)
    public static let floating = Style(color: Colors.blackAlpha10, radius: 16, x: 0, y: 8)
    
    /// Text/Icon on Image (legibility over images)
    public static let legibilityOnImage = MultiStyle(shadows: [
        Style(color: Colors.blackAlpha60, radius: 1.5, x: 0, y: 0),
        Style(color: Colors.blackAlpha40, radius: 1.25, x: 0, y: 0),
        Style(color: Colors.blackAlpha50, radius: 1, x: 0, y: 0),
        Style(color: Colors.black, radius: 0.5, x: 0, y: 0)
    ])
    
    /// Text/Icon on Overlay
    public static let legibilityOnOverlay = MultiStyle(shadows: [
        Style(color: Colors.blackAlpha20, radius: 1.5, x: 0, y: 0),
        Style(color: Colors.blackAlpha40, radius: 1.25, x: 0, y: 0),
        Style(color: Colors.blackAlpha30, radius: 1, x: 0, y: 0),
        Style(color: Colors.blackAlpha50, radius: 0.5, x: 0, y: 0)
    ])
}

// MARK: - View Extension

extension View {
    public func shadow(_ style: Shadows.Style) -> some View { style.apply(to: self) }
    public func shadow(_ style: Shadows.MultiStyle) -> some View { style.apply(to: self) }
}
