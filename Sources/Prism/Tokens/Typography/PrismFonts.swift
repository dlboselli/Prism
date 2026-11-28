//
//  PrismFonts.swift
//  Prism
//
//  Registers the Inter faces that ship inside the package.
//

import CoreText
import Foundation

/// Registration for the Inter font files bundled with Prism.
///
/// Typography styles register the fonts the first time one is created, so
/// SwiftUI code needs no setup. Call ``register()`` yourself only when you
/// look a face up by name before any style has been used, for example in a
/// `UINavigationBar` appearance set at launch.
public enum PrismFonts {
    private static let registration: Void = {
        let urls = Bundle.module.urls(forResourcesWithExtension: "ttf", subdirectory: nil) ?? []
        for url in urls {
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }()

    /// Registers the bundled fonts with the current process. Safe to call more than once.
    public static func register() {
        _ = registration
    }
}
