//
//  Motion.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  Animation timing and curve tokens for consistent motion throughout the app.
//

import SwiftUI

/// Prism Design System Motion Tokens
///
/// Usage:
/// ```swift
/// .animation(Motion.quick, value: isPressed)
/// .animation(Motion.standard, value: isExpanded)
/// withAnimation(Motion.spring) { ... }
/// ```
public struct Motion {
    
    // MARK: - Durations
    
    /// 0.1s - Instant feedback (button press, toggle)
    public static let instantDuration: Double = 0.1
    
    /// 0.15s - Quick transitions (hover states, small changes)
    public static let quickDuration: Double = 0.15
    
    /// 0.2s - Standard transitions (most UI changes)
    public static let standardDuration: Double = 0.2
    
    /// 0.3s - Moderate transitions (panels, cards)
    public static let moderateDuration: Double = 0.3
    
    /// 0.4s - Slow transitions (page transitions, modals)
    public static let slowDuration: Double = 0.4
    
    /// 0.5s - Deliberate transitions (complex animations)
    public static let deliberateDuration: Double = 0.5

    /// 1s - One pass of a looping indicator
    public static let loopDuration: Double = 1.0
    
    // MARK: - Standard Animations
    
    /// Instant feedback animation (0.1s ease-in-out)
    public static let instant: Animation = .easeInOut(duration: instantDuration)
    
    /// Quick animation (0.15s ease-in-out)
    public static let quick: Animation = .easeInOut(duration: quickDuration)
    
    /// Standard animation (0.2s ease-in-out)
    public static let standard: Animation = .easeInOut(duration: standardDuration)
    
    /// Moderate animation (0.3s ease-in-out)
    public static let moderate: Animation = .easeInOut(duration: moderateDuration)
    
    /// Slow animation (0.4s ease-in-out)
    public static let slow: Animation = .easeInOut(duration: slowDuration)
    
    /// Deliberate animation (0.5s ease-in-out)
    public static let deliberate: Animation = .easeInOut(duration: deliberateDuration)
    
    // MARK: - Spring Animations
    
    /// Standard spring animation
    public static let spring: Animation = .spring(response: 0.3, dampingFraction: 0.7)
    
    /// Bouncy spring animation
    public static let springBouncy: Animation = .spring(response: 0.4, dampingFraction: 0.6)
    
    /// Snappy spring animation
    public static let springSnappy: Animation = .spring(response: 0.25, dampingFraction: 0.8)
    
    /// Gentle spring animation
    public static let springGentle: Animation = .spring(response: 0.5, dampingFraction: 0.8)

    /// Quick spring with visible overshoot, for press and hover feedback on small controls
    public static let pop: Animation = .spring(response: 0.3, dampingFraction: 0.6)

    /// Settled spring for a progress value moving to a new position
    public static let progress: Animation = .spring(response: 0.4, dampingFraction: 0.8)
    
    // MARK: - Interactive Animations
    
    /// Button press feedback
    public static let buttonPress: Animation = instant
    
    /// Toggle switch animation
    public static let toggle: Animation = .easeInOut(duration: standardDuration)
    
    /// Card expand/collapse
    public static let cardTransition: Animation = moderate
    
    /// Sheet/modal presentation
    public static let sheetPresentation: Animation = springGentle
    
    /// List item insertion/removal
    public static let listItem: Animation = .easeInOut(duration: quickDuration)
    
    /// Fade in/out
    public static let fade: Animation = .easeInOut(duration: quickDuration)
    
    // MARK: - Motion Types
    
    /// Enter/Exit - Elements appearing or disappearing from the screen
    public static let enter: Animation = .easeOut(duration: moderateDuration)
    public static let exit: Animation = .easeIn(duration: standardDuration)
    
    /// Expand/Collapse - Elements growing or shrinking in place
    public static let expand: Animation = .spring(response: 0.35, dampingFraction: 0.75)
    public static let collapse: Animation = .spring(response: 0.3, dampingFraction: 0.8)
    
    /// Swap/Shuffle - Elements exchanging positions
    public static let swap: Animation = .spring(response: 0.4, dampingFraction: 0.7)
    public static let shuffle: Animation = .spring(response: 0.5, dampingFraction: 0.65)
    
    /// Move - Standard repositioning of elements
    public static let move: Animation = .spring(response: 0.35, dampingFraction: 0.8)
    
    /// Quick Move - Fast repositioning for responsive feedback
    public static let quickMove: Animation = .spring(response: 0.25, dampingFraction: 0.85)
    
    /// Passive Move - Subtle repositioning that shouldn't draw attention
    public static let passiveMove: Animation = .easeInOut(duration: slowDuration)
    
    // MARK: - Delays
    
    /// No delay
    public static let noDelay: Double = 0
    
    /// Short delay (0.05s)
    public static let shortDelay: Double = 0.05
    
    /// Standard delay (0.1s)
    public static let standardDelay: Double = 0.1
    
    /// Long delay (0.2s)
    public static let longDelay: Double = 0.2
}

// MARK: - View Extension

extension View {
    /// Apply standard PDS animation
    public func pdsAnimation<V: Equatable>(_ animation: Animation = Motion.standard, value: V) -> some View {
        self.animation(animation, value: value)
    }
    
    /// Apply button press animation
    public func pdsButtonAnimation<V: Equatable>(value: V) -> some View {
        self.animation(Motion.buttonPress, value: value)
    }
}

// MARK: - Transition Helpers

extension AnyTransition {
    /// Standard fade transition
    public static var pdsFade: AnyTransition {
        .opacity.animation(Motion.fade)
    }
    
    /// Slide up with fade
    public static var pdsSlideUp: AnyTransition {
        .asymmetric(
            insertion: .move(edge: .bottom).combined(with: .opacity),
            removal: .move(edge: .bottom).combined(with: .opacity)
        )
    }
    
    /// Scale with fade
    public static var pdsScale: AnyTransition {
        .scale(scale: 0.95).combined(with: .opacity)
    }
}

