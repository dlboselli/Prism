//
//  PrismApp.swift
//  Prism
//
//  Created by David Boselli on 11/22/25.
//

@_spi(Catalog) import Prism
import SwiftUI

@main
struct PrismApp: App {
    @AppStorage("appearanceMode") private var appearanceMode: String = AppearanceMode.auto.rawValue

    init() {
        // UIKit looks these faces up by name, so register them before any
        // typography style has had the chance to
        PrismFonts.register()

        // Navigation titles use Inter to match the rest of the system
        let appearance = UINavigationBar.appearance()
        if let largeFont = UIFont(name: "Inter-Bold", size: 34) {
            appearance.largeTitleTextAttributes = [
                .font: UIFontMetrics(forTextStyle: .largeTitle).scaledFont(for: largeFont)
            ]
        }
        if let inlineFont = UIFont(name: "Inter-SemiBold", size: 17) {
            appearance.titleTextAttributes = [
                .font: UIFontMetrics(forTextStyle: .headline).scaledFont(for: inlineFont)
            ]
        }
    }

    private var colorScheme: ColorScheme? {
        (AppearanceMode(rawValue: appearanceMode) ?? .auto).colorScheme
    }
    
    /// Set by `docs-site/capture.sh`: `-PrismCapture Toggle` shows that component's
    /// preview on its own, so the script can take a picture of it for the docs.
    private var captureName: String? {
        UserDefaults.standard.string(forKey: "PrismCapture")
    }

    var body: some Scene {
        WindowGroup {
            if let captureName {
                PrismCatalog.preview(captureName)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Colors.backgroundSurface)
                    .statusBarHidden()
                    .persistentSystemOverlays(.hidden)
            } else {
                ContentView()
                    .preferredColorScheme(colorScheme)
            }
        }
    }
}
