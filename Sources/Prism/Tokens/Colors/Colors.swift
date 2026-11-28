//
//  Colors.swift
//  Prism
//
//  Created by David Boselli on 11/22/25.
//

import SwiftUI
import UIKit

/// Prism Design System Colors
/// Scale: 50 (lightest) → 950 (darkest), 500 = base
public struct Colors {
    
    // ═══════════════════════════════════════════════════════════════════════════
    // MARK: - Primary Accent Configuration
    // ═══════════════════════════════════════════════════════════════════════════
    // Change these to swap the app's primary accent color
    
    private static let accent50 = green50
    private static let accent100 = green100
    private static let accent200 = green200
    private static let accent300 = green300
    private static let accent400 = green400
    private static let accent500 = green500
    private static let accent600 = green600
    private static let accent700 = green700
    private static let accent800 = green800
    private static let accent900 = green900
    private static let accent950 = green950
    
    // ═══════════════════════════════════════════════════════════════════════════
    // MARK: - Semantic Colors
    // ═══════════════════════════════════════════════════════════════════════════
    
    // MARK: Accent, static, and status
    // These render the same in light and dark mode

    public static var accent: Color { Color(light: accent600, dark: accent600) }
    public static var accentSubtle: Color { Color(light: accent100, dark: accent600.opacity(0.2)) }
    public static var textAccent: Color { Color(light: accent700, dark: accent400) }
    public static var staticBlack: Color { black }
    public static var staticBlackOverlay: Color { black.opacity(0.4) }
    public static var staticWhite: Color { white }
    public static var negative: Color { Color(light: red600, dark: red600) }
    public static var negativeSubtle: Color { Color(light: red100, dark: red600.opacity(0.2)) }
    public static var positive: Color { Color(light: green600, dark: green600) }
    public static var positiveSubtle: Color { Color(light: green100, dark: green600.opacity(0.2)) }
    public static var warning: Color { Color(light: yellow600, dark: yellow600) }
    public static var warningSubtle: Color { Color(light: yellow100, dark: yellow600.opacity(0.2)) }
    
    // MARK: Text
    
    public static var textPrimary: Color { Color(light: gray950, dark: gray100) }
    public static var textPrimaryOnEmphasis: Color { white }
    public static var textPrimaryOnImage: Color { white }
    public static var textSecondary: Color { Color(light: gray600, dark: gray300) }
    public static var textSecondaryOnEmphasis: Color { white.opacity(0.9) }
    public static var textSecondaryOnImage: Color { white.opacity(0.8) }
    public static var textPlaceholder: Color { Color(light: gray600, dark: gray300) }
    public static var textPlaceholderOnEmphasis: Color { white.opacity(0.9) }
    public static var textPlaceholderOnImage: Color { white.opacity(0.8) }
    public static var textDisabled: Color { Color(light: gray400, dark: gray500) }
    public static var textDisabledOnEmphasis: Color { white.opacity(0.9) }
    public static var textDisabledOnImage: Color { white.opacity(0.5) }
    public static var textLinkOnEmphasis: Color { white }
    public static var textLinkOnImage: Color { white }
    
    // MARK: Icon
    
    public static var iconPrimary: Color { Color(light: gray950, dark: gray100) }
    public static var iconPrimaryOnEmphasis: Color { white }
    public static var iconPrimaryOnImage: Color { white }
    public static var iconSecondary: Color { Color(light: gray600, dark: gray300) }
    public static var iconSecondaryOnEmphasis: Color { white.opacity(0.9) }
    public static var iconSecondaryOnImage: Color { white.opacity(0.8) }
    public static var iconPlaceholder: Color { Color(light: gray600, dark: gray300) }
    public static var iconPlaceholderOnEmphasis: Color { white.opacity(0.9) }
    public static var iconPlaceholderOnImage: Color { white.opacity(0.5) }
    public static var iconDisabled: Color { Color(light: gray400, dark: gray500) }
    public static var iconDisabledOnEmphasis: Color { white.opacity(0.5) }
    public static var iconDisabledOnImage: Color { white.opacity(0.5) }
    
    // MARK: Background
    
    public static var backgroundSurface: Color { Color(light: white, dark: gray900) }
    public static var backgroundSubtle: Color { Color(light: gray100, dark: white.opacity(0.1)) }
    public static var backgroundCanvas: Color { Color(light: gray200, dark: gray950) }
    public static var backgroundCard: Color { Color(light: white, dark: gray800) }
    public static var backgroundCardMuted: Color { Color(light: gray50, dark: gray800) }
    public static var backgroundCardInverse: Color { gray800 }
    public static var backgroundCardOnEmphasis: Color { white.opacity(0.15) }
    public static var backgroundCardOnImage: Color { gray900.opacity(0.6) }
    public static var backgroundNavBar: Color { Color(light: white, dark: gray900) }
    public static var backgroundPopover: Color { Color(light: white, dark: gray700) }
    public static var backgroundBottomSheet: Color { Color(light: white, dark: gray900) }
    public static var separator: Color { Color(light: gray200, dark: gray600) }
    public static var separatorOnEmphasis: Color { gray700 }
    public static var separatorOnImage: Color { gray700 }
    public static var backgroundOverlayOnSurface: Color { Color(light: black.opacity(0.4), dark: black.opacity(0.6)) }
    public static var backgroundOverlayOnImage: Color { black.opacity(0.8) }
    public static var backgroundOverlayOnImageLight: Color { black.opacity(0.35) }
    
    // MARK: Elevation (Borders & Shadows)
    
    public static var borderDefault: Color { Color(light: black.opacity(0.05), dark: white.opacity(0.1)) }
    public static var borderInteractive: Color { Color(light: black.opacity(0.1), dark: white.opacity(0.05)) }
    public static var borderStrong: Color { Color(light: gray200, dark: white.opacity(0.05)) }
    public static var borderFocus: Color { Color(light: gray950.opacity(0.15), dark: white.opacity(0.05)) }
    public static var shadowLight: Color { Color(light: black.opacity(0.05), dark: black.opacity(0.1)) }
    public static var shadowMedium: Color { Color(light: black.opacity(0.05), dark: black.opacity(0.1)) }
    public static var shadowStrong: Color { Color(light: black.opacity(0.1), dark: black.opacity(0.15)) }
    
    // MARK: Data Visualization
    
    public static var datavizPrimary: Color { blue500 }
    public static var datavizSecondary: Color { Color(light: blue700, dark: blue100) }
    
    // ═══════════════════════════════════════════════════════════════════════════
    // MARK: - Component Colors
    // ═══════════════════════════════════════════════════════════════════════════
    
    /// Button colors, grouped by variant
    public struct Button {
        // Primary
        public static var primaryBackground: Color { Colors.accent600 }
        public static var primaryBackgroundPressed: Color { Color(light: Colors.accent700, dark: Colors.accent600) }
        public static var primaryBackgroundOnEmphasis: Color { Colors.white }
        public static var primaryOnImage: Color { Colors.white }
        public static var primaryIcon: Color { Colors.white }
        public static var primaryIconOnEmphasis: Color { Colors.black }
        public static var primaryIconOnImage: Color { Colors.gray950 }
        public static var primaryText: Color { Colors.white }
        public static var primaryTextOnEmphasis: Color { Colors.black }
        public static var primaryTextOnImage: Color { Colors.gray950 }

        // Primary Subtle
        public static var primarySubtleBackground: Color { Color(light: Colors.accent100, dark: Colors.accent600.opacity(0.2)) }
        public static var primarySubtleIcon: Color { Colors.accent }
        public static var primarySubtleText: Color { Colors.textAccent }

        // Secondary
        public static var secondaryBackground: Color { Color(light: Colors.gray100, dark: Colors.white.opacity(0.1)) }
        public static var secondaryBackgroundOnEmphasis: Color { Colors.black.opacity(0.15) }
        public static var secondaryBackgroundOnImage: Color { Colors.gray900.opacity(0.6) }
        public static var secondaryIcon: Color { Color(light: Colors.gray950, dark: Colors.gray100) }
        public static var secondaryIconOnEmphasis: Color { Colors.white }
        public static var secondaryIconOnImage: Color { Colors.white }
        public static var secondaryText: Color { Color(light: Colors.gray950, dark: Colors.gray100) }
        public static var secondaryTextOnEmphasis: Color { Colors.white }
        public static var secondaryTextOnImage: Color { Colors.white }

        // Destructive
        public static var destructiveBackground: Color { Colors.negative }
        public static var destructiveBackgroundPressed: Color { Color(light: Colors.red700, dark: Colors.red700) }
        public static var destructiveText: Color { Colors.white }

        // Destructive Subtle
        public static var destructiveSubtleBackground: Color { Color(light: Colors.red100, dark: Colors.red600.opacity(0.2)) }
        public static var destructiveSubtleText: Color { Color(light: Colors.red600, dark: Colors.red300) }

        // Warning
        public static var warningBackground: Color { Colors.warning }
        public static var warningBackgroundPressed: Color { Color(light: Colors.yellow700, dark: Colors.yellow700) }
        public static var warningText: Color { Colors.white }

        // Warning Subtle
        public static var warningSubtleBackground: Color { Color(light: Colors.yellow100, dark: Colors.yellow600.opacity(0.2)) }
        public static var warningSubtleText: Color { Color(light: Colors.yellow600, dark: Colors.yellow300) }

        // Disabled
        public static var disabledBackground: Color { Color(light: Colors.gray200, dark: Colors.white.opacity(0.1)) }
    }
    
    // Text Input
    public static var textInputActiveInnerBorder: Color { Color(light: accent600, dark: accent500) }
    public static var textInputInactiveInnerBorder: Color { Color(light: gray200, dark: gray700) }
    public static var textInputBarBackground: Color { Color(light: gray100, dark: white.opacity(0.1)) }
    public static var textHighlight: Color { Color(light: accent200, dark: accent700) }
    
    // Toggle/Switch
    public static var switchOnBackground: Color { accent600 }
    public static var switchOnHandle: Color { white }
    public static var switchOffBackground: Color { Color(light: gray400, dark: gray500) }
    public static var switchOffHandle: Color { white }
    public static var switchDisabledBackground: Color { Color(light: gray100, dark: white.opacity(0.1)) }
    public static var switchDisabledHandle: Color { Color(light: gray300, dark: gray500) }
    
    // Tooltip
    
    // Indicators
    public static var activeDot: Color { accent }
    public static var inactiveDot: Color { Color(light: gray300, dark: gray600) }
    
    // Actor (Profile Photos)
    public static var avatarPlaceholderBackground: Color { Color(light: gray200, dark: gray700) }
    public static var avatarInitialsBackground: Color { accent }
    public static var avatarOnlineIndicator: Color { Color(light: green500, dark: green400) }
    public static var avatarOfflineIndicator: Color { Color(light: gray400, dark: gray500) }
    
    // Miscellaneous
    public static var bottomSheetHandle: Color { Color(light: gray300, dark: gray600) }
    public static var mediaBorder: Color { black.opacity(0.1) }
    public static var imagePlaceholder: Color { Color(light: gray200, dark: gray700) }
    
    public static var overlayScrim: Color { Color(light: black.opacity(0.6), dark: black.opacity(0.8)) }

    // Surface-colored legibility scrim for titles/chrome over busy content
    // (maps, media). Use as gradient stops from scrimSurface → scrimSurfaceClear.
    public static var scrimSurface: Color { backgroundSurface.opacity(0.95) }
    public static var scrimSurfaceSoft: Color { backgroundSurface.opacity(0.8) }
    public static var scrimSurfaceClear: Color { backgroundSurface.opacity(0.0) }
    public static var tabBarBackground: Color { backgroundNavBar }
    public static var tabSelected: Color { Color(light: gray950, dark: gray100) }
    public static var tabUnselected: Color { Color(light: gray500, dark: gray400) }
    
    // ═══════════════════════════════════════════════════════════════════════════
    // MARK: - Raw Color Tokens (50-950 Scale)
    // ═══════════════════════════════════════════════════════════════════════════
    
    // Base
    public static let black = Color(red: 0, green: 0, blue: 0)
    public static let white = Color(red: 1, green: 1, blue: 1)
    
    // Gray
    public static let gray50 = Color(red: 0.98, green: 0.98, blue: 0.98)
    public static let gray100 = Color(red: 0.96, green: 0.96, blue: 0.96)
    public static let gray200 = Color(red: 0.90, green: 0.90, blue: 0.90)
    public static let gray300 = Color(red: 0.83, green: 0.83, blue: 0.83)
    public static let gray400 = Color(red: 0.64, green: 0.64, blue: 0.64)
    public static let gray500 = Color(red: 0.45, green: 0.45, blue: 0.45)
    public static let gray600 = Color(red: 0.36, green: 0.36, blue: 0.36)
    public static let gray700 = Color(red: 0.27, green: 0.27, blue: 0.27)
    public static let gray800 = Color(red: 0.18, green: 0.18, blue: 0.18)
    public static let gray900 = Color(red: 0.11, green: 0.11, blue: 0.11)
    public static let gray950 = Color(red: 0.05, green: 0.05, blue: 0.05)
    
    // Blue
    public static let blue50 = Color(red: 0.94, green: 0.97, blue: 1.00)
    public static let blue100 = Color(red: 0.88, green: 0.93, blue: 1.00)
    public static let blue200 = Color(red: 0.75, green: 0.86, blue: 0.99)
    public static let blue300 = Color(red: 0.58, green: 0.75, blue: 0.98)
    public static let blue400 = Color(red: 0.38, green: 0.62, blue: 0.96)
    public static let blue500 = Color(red: 0.23, green: 0.51, blue: 0.96)
    public static let blue600 = Color(red: 0.15, green: 0.39, blue: 0.92)
    public static let blue700 = Color(red: 0.11, green: 0.31, blue: 0.85)
    public static let blue800 = Color(red: 0.12, green: 0.25, blue: 0.69)
    public static let blue900 = Color(red: 0.12, green: 0.23, blue: 0.55)
    public static let blue950 = Color(red: 0.09, green: 0.15, blue: 0.34)
    
    // Red
    public static let red50 = Color(red: 1.00, green: 0.95, blue: 0.95)
    public static let red100 = Color(red: 1.00, green: 0.89, blue: 0.89)
    public static let red200 = Color(red: 1.00, green: 0.79, blue: 0.79)
    public static let red300 = Color(red: 0.99, green: 0.65, blue: 0.65)
    public static let red400 = Color(red: 0.97, green: 0.44, blue: 0.44)
    public static let red500 = Color(red: 0.94, green: 0.27, blue: 0.27)
    public static let red600 = Color(red: 0.86, green: 0.15, blue: 0.15)
    public static let red700 = Color(red: 0.73, green: 0.11, blue: 0.11)
    public static let red800 = Color(red: 0.60, green: 0.11, blue: 0.11)
    public static let red900 = Color(red: 0.50, green: 0.13, blue: 0.13)
    public static let red950 = Color(red: 0.27, green: 0.04, blue: 0.04)
    
    // Green
    public static let green50 = Color(red: 0.94, green: 0.99, blue: 0.95)
    public static let green100 = Color(red: 0.86, green: 0.97, blue: 0.88)
    public static let green200 = Color(red: 0.73, green: 0.94, blue: 0.77)
    public static let green300 = Color(red: 0.52, green: 0.88, blue: 0.60)
    public static let green400 = Color(red: 0.29, green: 0.78, blue: 0.42)
    public static let green500 = Color(red: 0.13, green: 0.65, blue: 0.32)
    public static let green600 = Color(red: 0.09, green: 0.53, blue: 0.26)
    public static let green700 = Color(red: 0.08, green: 0.42, blue: 0.22)
    public static let green800 = Color(red: 0.09, green: 0.33, blue: 0.19)
    public static let green900 = Color(red: 0.08, green: 0.27, blue: 0.17)
    public static let green950 = Color(red: 0.03, green: 0.15, blue: 0.09)
    
    // Yellow
    public static let yellow50 = Color(red: 1.00, green: 0.99, blue: 0.91)
    public static let yellow100 = Color(red: 1.00, green: 0.98, blue: 0.77)
    public static let yellow200 = Color(red: 1.00, green: 0.94, blue: 0.54)
    public static let yellow300 = Color(red: 0.99, green: 0.88, blue: 0.28)
    public static let yellow400 = Color(red: 0.98, green: 0.80, blue: 0.08)
    public static let yellow500 = Color(red: 0.92, green: 0.70, blue: 0.03)
    public static let yellow600 = Color(red: 0.80, green: 0.54, blue: 0.02)
    public static let yellow700 = Color(red: 0.64, green: 0.39, blue: 0.04)
    public static let yellow800 = Color(red: 0.52, green: 0.31, blue: 0.07)
    public static let yellow900 = Color(red: 0.44, green: 0.26, blue: 0.08)
    public static let yellow950 = Color(red: 0.26, green: 0.13, blue: 0.03)
    
    // Orange
    public static let orange50 = Color(red: 1.00, green: 0.97, blue: 0.93)
    public static let orange100 = Color(red: 1.00, green: 0.93, blue: 0.84)
    public static let orange200 = Color(red: 1.00, green: 0.84, blue: 0.66)
    public static let orange300 = Color(red: 0.99, green: 0.72, blue: 0.45)
    public static let orange400 = Color(red: 0.98, green: 0.57, blue: 0.24)
    public static let orange500 = Color(red: 0.96, green: 0.45, blue: 0.09)
    public static let orange600 = Color(red: 0.91, green: 0.35, blue: 0.05)
    public static let orange700 = Color(red: 0.76, green: 0.26, blue: 0.05)
    public static let orange800 = Color(red: 0.60, green: 0.21, blue: 0.06)
    public static let orange900 = Color(red: 0.49, green: 0.18, blue: 0.07)
    public static let orange950 = Color(red: 0.26, green: 0.08, blue: 0.02)
    
    // Cyan
    public static let cyan50 = Color(red: 0.93, green: 0.99, blue: 1.00)
    public static let cyan100 = Color(red: 0.81, green: 0.98, blue: 1.00)
    public static let cyan200 = Color(red: 0.65, green: 0.95, blue: 0.99)
    public static let cyan300 = Color(red: 0.40, green: 0.90, blue: 0.98)
    public static let cyan400 = Color(red: 0.13, green: 0.80, blue: 0.93)
    public static let cyan500 = Color(red: 0.02, green: 0.65, blue: 0.78)
    public static let cyan600 = Color(red: 0.03, green: 0.52, blue: 0.66)
    public static let cyan700 = Color(red: 0.05, green: 0.42, blue: 0.53)
    public static let cyan800 = Color(red: 0.08, green: 0.34, blue: 0.43)
    public static let cyan900 = Color(red: 0.09, green: 0.28, blue: 0.36)
    public static let cyan950 = Color(red: 0.05, green: 0.18, blue: 0.24)
    
    // Teal
    public static let teal50 = Color(red: 0.94, green: 0.99, blue: 0.98)
    public static let teal100 = Color(red: 0.80, green: 0.97, blue: 0.94)
    public static let teal200 = Color(red: 0.60, green: 0.94, blue: 0.88)
    public static let teal300 = Color(red: 0.37, green: 0.87, blue: 0.80)
    public static let teal400 = Color(red: 0.18, green: 0.76, blue: 0.70)
    public static let teal500 = Color(red: 0.08, green: 0.63, blue: 0.58)
    public static let teal600 = Color(red: 0.05, green: 0.50, blue: 0.47)
    public static let teal700 = Color(red: 0.06, green: 0.40, blue: 0.38)
    public static let teal800 = Color(red: 0.07, green: 0.32, blue: 0.31)
    public static let teal900 = Color(red: 0.08, green: 0.27, blue: 0.26)
    public static let teal950 = Color(red: 0.02, green: 0.16, blue: 0.16)
    
    // Pink
    public static let pink50 = Color(red: 1.00, green: 0.95, blue: 0.97)
    public static let pink100 = Color(red: 1.00, green: 0.90, blue: 0.95)
    public static let pink200 = Color(red: 1.00, green: 0.81, blue: 0.89)
    public static let pink300 = Color(red: 0.99, green: 0.65, blue: 0.79)
    public static let pink400 = Color(red: 0.98, green: 0.45, blue: 0.65)
    public static let pink500 = Color(red: 0.93, green: 0.28, blue: 0.49)
    public static let pink600 = Color(red: 0.86, green: 0.15, blue: 0.37)
    public static let pink700 = Color(red: 0.74, green: 0.10, blue: 0.28)
    public static let pink800 = Color(red: 0.61, green: 0.11, blue: 0.25)
    public static let pink900 = Color(red: 0.51, green: 0.12, blue: 0.23)
    public static let pink950 = Color(red: 0.31, green: 0.04, blue: 0.11)
    
    // Purple
    public static let purple50 = Color(red: 0.98, green: 0.96, blue: 1.00)
    public static let purple100 = Color(red: 0.95, green: 0.91, blue: 1.00)
    public static let purple200 = Color(red: 0.91, green: 0.84, blue: 1.00)
    public static let purple300 = Color(red: 0.85, green: 0.71, blue: 0.99)
    public static let purple400 = Color(red: 0.75, green: 0.52, blue: 0.98)
    public static let purple500 = Color(red: 0.66, green: 0.33, blue: 0.97)
    public static let purple600 = Color(red: 0.58, green: 0.20, blue: 0.92)
    public static let purple700 = Color(red: 0.50, green: 0.14, blue: 0.80)
    public static let purple800 = Color(red: 0.42, green: 0.13, blue: 0.65)
    public static let purple900 = Color(red: 0.35, green: 0.12, blue: 0.53)
    public static let purple950 = Color(red: 0.23, green: 0.05, blue: 0.36)
    
    // Violet (blue-shifted purple / indigo-like)
    public static let violet50 = Color(red: 0.93, green: 0.94, blue: 1.00)
    public static let violet100 = Color(red: 0.88, green: 0.89, blue: 1.00)
    public static let violet200 = Color(red: 0.78, green: 0.80, blue: 1.00)
    public static let violet300 = Color(red: 0.64, green: 0.67, blue: 0.98)
    public static let violet400 = Color(red: 0.50, green: 0.50, blue: 0.95)
    public static let violet500 = Color(red: 0.39, green: 0.35, blue: 0.91)
    public static let violet600 = Color(red: 0.31, green: 0.25, blue: 0.85)
    public static let violet700 = Color(red: 0.26, green: 0.21, blue: 0.72)
    public static let violet800 = Color(red: 0.22, green: 0.18, blue: 0.60)
    public static let violet900 = Color(red: 0.19, green: 0.16, blue: 0.49)
    public static let violet950 = Color(red: 0.12, green: 0.09, blue: 0.32)
    
    // Magenta (red-shifted pink / warm rose)
    public static let magenta50 = Color(red: 1.00, green: 0.94, blue: 0.96)
    public static let magenta100 = Color(red: 1.00, green: 0.87, blue: 0.91)
    public static let magenta200 = Color(red: 1.00, green: 0.75, blue: 0.83)
    public static let magenta300 = Color(red: 0.98, green: 0.56, blue: 0.70)
    public static let magenta400 = Color(red: 0.95, green: 0.36, blue: 0.55)
    public static let magenta500 = Color(red: 0.88, green: 0.20, blue: 0.42)
    public static let magenta600 = Color(red: 0.76, green: 0.12, blue: 0.32)
    public static let magenta700 = Color(red: 0.64, green: 0.09, blue: 0.25)
    public static let magenta800 = Color(red: 0.53, green: 0.10, blue: 0.22)
    public static let magenta900 = Color(red: 0.45, green: 0.11, blue: 0.20)
    public static let magenta950 = Color(red: 0.28, green: 0.04, blue: 0.10)
    
    // Fuchsia (blue-shifted pink / electric purple-pink)
    public static let fuchsia50 = Color(red: 0.98, green: 0.95, blue: 1.00)
    public static let fuchsia100 = Color(red: 0.96, green: 0.89, blue: 1.00)
    public static let fuchsia200 = Color(red: 0.94, green: 0.79, blue: 1.00)
    public static let fuchsia300 = Color(red: 0.90, green: 0.62, blue: 0.98)
    public static let fuchsia400 = Color(red: 0.85, green: 0.42, blue: 0.94)
    public static let fuchsia500 = Color(red: 0.75, green: 0.25, blue: 0.85)
    public static let fuchsia600 = Color(red: 0.64, green: 0.15, blue: 0.72)
    public static let fuchsia700 = Color(red: 0.53, green: 0.11, blue: 0.60)
    public static let fuchsia800 = Color(red: 0.44, green: 0.11, blue: 0.49)
    public static let fuchsia900 = Color(red: 0.37, green: 0.11, blue: 0.40)
    public static let fuchsia950 = Color(red: 0.24, green: 0.04, blue: 0.26)
    
    // Lime
    public static let lime50 = Color(red: 0.97, green: 1.00, blue: 0.91)
    public static let lime100 = Color(red: 0.93, green: 0.99, blue: 0.79)
    public static let lime200 = Color(red: 0.85, green: 0.98, blue: 0.60)
    public static let lime300 = Color(red: 0.74, green: 0.95, blue: 0.39)
    public static let lime400 = Color(red: 0.64, green: 0.90, blue: 0.22)
    public static let lime500 = Color(red: 0.52, green: 0.80, blue: 0.08)
    public static let lime600 = Color(red: 0.40, green: 0.64, blue: 0.04)
    public static let lime700 = Color(red: 0.31, green: 0.49, blue: 0.05)
    public static let lime800 = Color(red: 0.26, green: 0.39, blue: 0.07)
    public static let lime900 = Color(red: 0.23, green: 0.33, blue: 0.08)
    public static let lime950 = Color(red: 0.10, green: 0.19, blue: 0.02)
    
    // Orange Red
    public static let orangeRed50 = Color(red: 1.00, green: 0.96, blue: 0.94)
    public static let orangeRed100 = Color(red: 1.00, green: 0.90, blue: 0.86)
    public static let orangeRed200 = Color(red: 1.00, green: 0.80, blue: 0.72)
    public static let orangeRed300 = Color(red: 0.99, green: 0.65, blue: 0.53)
    public static let orangeRed400 = Color(red: 0.98, green: 0.47, blue: 0.33)
    public static let orangeRed500 = Color(red: 0.96, green: 0.33, blue: 0.19)
    public static let orangeRed600 = Color(red: 0.90, green: 0.25, blue: 0.13)
    public static let orangeRed700 = Color(red: 0.76, green: 0.19, blue: 0.11)
    public static let orangeRed800 = Color(red: 0.62, green: 0.17, blue: 0.11)
    public static let orangeRed900 = Color(red: 0.51, green: 0.17, blue: 0.12)
    public static let orangeRed950 = Color(red: 0.28, green: 0.06, blue: 0.04)
    
    // ═══════════════════════════════════════════════════════════════════════════
    // MARK: - Alpha Variants
    // ═══════════════════════════════════════════════════════════════════════════
    
    // Black Alpha
    public static let blackAlpha05 = black.opacity(0.05)
    public static let blackAlpha10 = black.opacity(0.1)
    public static let blackAlpha15 = black.opacity(0.15)
    public static let blackAlpha20 = black.opacity(0.2)
    public static let blackAlpha30 = black.opacity(0.3)
    public static let blackAlpha40 = black.opacity(0.4)
    public static let blackAlpha50 = black.opacity(0.5)
    public static let blackAlpha60 = black.opacity(0.6)
    public static let blackAlpha80 = black.opacity(0.8)
    
    // White Alpha
    public static let whiteAlpha05 = white.opacity(0.05)
    public static let whiteAlpha10 = white.opacity(0.1)
    public static let whiteAlpha15 = white.opacity(0.15)
    public static let whiteAlpha20 = white.opacity(0.2)
    public static let whiteAlpha30 = white.opacity(0.3)
    public static let whiteAlpha40 = white.opacity(0.4)
    public static let whiteAlpha50 = white.opacity(0.5)
    public static let whiteAlpha60 = white.opacity(0.6)
    public static let whiteAlpha80 = white.opacity(0.8)
    public static let whiteAlpha90 = white.opacity(0.9)
    
}

// MARK: - Color Extension

extension Color {
    public init(light: Color, dark: Color) {
        self.init(UIColor { $0.userInterfaceStyle == .dark ? UIColor(dark) : UIColor(light) })
    }
}

// MARK: - Environment

extension EnvironmentValues {
    public var isDarkMode: Bool { colorScheme == .dark }
}

// MARK: - Surface Background Extension

extension View {
    /// Applies a full-bleed surface background that extends into safe areas
    /// 
    /// Use this instead of `.background(Colors.backgroundSurface)` to prevent edge gaps.
    /// This is the standard SwiftUI pattern: `.background(color.ignoresSafeArea())`
    ///
    /// Usage:
    /// ```swift
    /// ScrollView { content }
    ///     .pdsSurfaceBackground()
    /// ```
    public func pdsSurfaceBackground(_ color: Color = Colors.backgroundSurface) -> some View {
        self.background(color.ignoresSafeArea())
    }
}
