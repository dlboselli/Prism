//
//  Spacing.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  Scale-based spacing tokens for consistent layout throughout the app.
//

import SwiftUI

/// Prism Design System Spacing Tokens
///
/// Usage:
/// ```swift
/// .padding(.horizontal, Spacing.md)
/// .padding(Spacing.lg)
/// HStack(spacing: Spacing.sm) { ... }
/// ```
public struct Spacing {
    
    // MARK: - Base Scale
    //
    // Half steps sit between two base steps. Each is named for the
    // smaller neighbor with a `Plus` suffix, so `xsPlus` is the step
    // between `xs` and `sm`.

    /// 2pt - Hairline gaps between tightly grouped elements
    public static let xxxs: CGFloat = 2

    /// 4pt - Extra extra small spacing
    public static let xxs: CGFloat = 4

    /// 6pt - Half step between xxs and xs
    public static let xxsPlus: CGFloat = 6

    /// 8pt - Extra small spacing
    public static let xs: CGFloat = 8

    /// 10pt - Half step between xs and sm
    public static let xsPlus: CGFloat = 10

    /// 12pt - Small spacing
    public static let sm: CGFloat = 12

    /// 14pt - Half step between sm and md
    public static let smPlus: CGFloat = 14

    /// 16pt - Medium spacing (default)
    public static let md: CGFloat = 16

    /// 20pt - Half step between md and lg
    public static let mdPlus: CGFloat = 20
    
    /// 24pt - Large spacing
    public static let lg: CGFloat = 24
    
    /// 32pt - Extra large spacing
    public static let xl: CGFloat = 32
    
    /// 48pt - Extra extra large spacing
    public static let xxl: CGFloat = 48
    
    /// 64pt - Extra extra extra large spacing
    public static let xxxl: CGFloat = 64
    
    // MARK: - Semantic Aliases
    
    /// Standard horizontal page padding (16pt)
    public static let pagePadding: CGFloat = md
    
    /// Standard content padding (16pt)
    public static let contentPadding: CGFloat = md
    
    /// Compact cell padding (12pt)
    public static let cellPadding: CGFloat = sm
    
    /// Standard cell vertical padding (12pt)
    public static let cellVertical: CGFloat = sm
    
    /// Standard cell horizontal padding (16pt)
    public static let cellHorizontal: CGFloat = md
    
    /// Spacing between icon and label (8pt)
    public static let iconGap: CGFloat = xs
    
    /// Spacing between stacked items (12pt)
    public static let stackGap: CGFloat = sm
    
    /// Spacing between sections (24pt)
    public static let sectionGap: CGFloat = lg
    
    /// Inset for grouped content (16pt)
    public static let groupInset: CGFloat = md
    
    /// Button internal horizontal padding (16pt)
    public static let buttonHorizontal: CGFloat = md
    
    /// Button internal vertical padding (12pt)
    public static let buttonVertical: CGFloat = sm
    
    /// Input field internal padding (12pt)
    public static let inputPadding: CGFloat = sm
    
    /// Card internal padding (16pt)
    public static let cardPadding: CGFloat = md
    
    /// Modal/sheet padding (24pt)
    public static let sheetPadding: CGFloat = lg
}

// MARK: - EdgeInsets Extensions

extension EdgeInsets {
    /// Standard page insets
    public static var pdsPage: EdgeInsets {
        EdgeInsets(top: Spacing.md, leading: Spacing.md, bottom: Spacing.md, trailing: Spacing.md)
    }
    
    /// Standard cell insets
    public static var pdsCell: EdgeInsets {
        EdgeInsets(top: Spacing.sm, leading: Spacing.md, bottom: Spacing.sm, trailing: Spacing.md)
    }
    
    /// Card content insets
    public static var pdsCard: EdgeInsets {
        EdgeInsets(top: Spacing.md, leading: Spacing.md, bottom: Spacing.md, trailing: Spacing.md)
    }
}

// MARK: - View Extension

extension View {
    /// Apply standard page padding
    public func pdsPagePadding() -> some View {
        self.padding(.horizontal, Spacing.pagePadding)
    }
    
    /// Apply standard cell padding
    public func pdsCellPadding() -> some View {
        self.padding(.horizontal, Spacing.cellHorizontal)
            .padding(.vertical, Spacing.cellVertical)
    }
    
    /// Apply standard card padding
    public func pdsCardPadding() -> some View {
        self.padding(Spacing.cardPadding)
    }
    
    /// Apply vertical padding for a text scale
    ///
    /// Usage:
    /// ```swift
    /// VStack(spacing: PDSTextScale.compact.lineSpacing) {
    ///     Text("Title").typography(PDSTextScale.compact.headline)
    ///     Text("Body").typography(PDSTextScale.compact.body)
    /// }
    /// .pdsTextPadding(.compact)
    /// ```
    public func pdsTextPadding(_ scale: PDSTextScale) -> some View {
        self.padding(.vertical, scale.verticalPadding)
    }
}

