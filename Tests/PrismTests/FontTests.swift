//
//  FontTests.swift
//  PrismTests
//
//  Confirms the Inter faces ship in the package bundle and register.
//

import UIKit
import XCTest
@testable import Prism

final class FontTests: XCTestCase {
    func testBundledFacesRegister() {
        PrismFonts.register()

        for name in ["Inter-Regular", "Inter-Medium", "Inter-SemiBold", "Inter-Bold"] {
            XCTAssertNotNil(UIFont(name: name, size: 17), "\(name) should be available after registration")
        }
    }

    func testTypographyStylesRegisterFontsOnFirstUse() {
        _ = Typography.body2
        XCTAssertNotNil(UIFont(name: "Inter-Regular", size: 17))
    }
}
