//
//  GlassSurface.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  Liquid Glass for the pieces that float above content: bars, toasts,
//  banners, callouts, input bars, and round buttons. Content components
//  such as cards, cells, and badges stay flat.
//
//  Usage:
//  ```swift
//  Label("Saved", systemImage: "checkmark")
//      .padding()
//      .pdsGlass(in: Capsule())
//  ```
//

import SwiftUI

extension View {
    /// Puts the view on a Liquid Glass surface.
    ///
    /// The system adapts the glass to light and dark appearance and to the
    /// Reduce Transparency and Increase Contrast settings.
    ///
    /// - Parameters:
    ///   - shape: The shape of the glass.
    ///   - tint: A color mixed into the glass, for a selected or emphasized surface.
    ///   - interactive: Pass `true` when the surface is a control, so it reacts to touch.
    public func pdsGlass<S: Shape>(
        in shape: S,
        tint: Color? = nil,
        interactive: Bool = false
    ) -> some View {
        glassEffect(Glass.regular.tint(tint).interactive(interactive), in: shape)
    }
}
