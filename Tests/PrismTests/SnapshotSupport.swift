//
//  SnapshotSupport.swift
//  PrismTests
//
//  A small image snapshot harness with no third-party dependencies.
//  It renders a SwiftUI view into a fixed canvas in light and dark,
//  then compares each render with a reference PNG in __Snapshots__.
//
//  A missing reference is recorded and the test fails once, so a new
//  component cannot pass without a reviewed image. To re-record
//  everything, run the tests with PRISM_RECORD_SNAPSHOTS=1 (from
//  xcodebuild, set TEST_RUNNER_PRISM_RECORD_SNAPSHOTS=1).
//

import SwiftUI
import UIKit
import XCTest
@testable import Prism

@MainActor
enum Snapshot {
    /// Canvas size in points. References are stored at 2x.
    static let canvas = CGSize(width: 390, height: 844)
    static let scale: CGFloat = 2

    /// A color channel must move by more than this to count as a changed pixel.
    /// Absorbs antialiasing differences between simulator runtimes.
    static let channelTolerance = 24

    /// The share of pixels allowed to change before a snapshot fails.
    static let maxChangedFraction = 0.005

    static let directory = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent()
        .appendingPathComponent("__Snapshots__", isDirectory: true)

    static var isRecording: Bool {
        ProcessInfo.processInfo.environment["PRISM_RECORD_SNAPSHOTS"] == "1"
    }

    // MARK: - Rendering

    static func render<Content: View>(_ content: Content, style: UIUserInterfaceStyle) -> UIImage {
        // Pin the text size. A simulator keeps whatever Dynamic Type setting
        // it was last given, and references must not depend on that.
        let root = content
            .frame(width: canvas.width, height: canvas.height)
            .background(Colors.backgroundSurface)
            .dynamicTypeSize(.large)

        let controller = UIHostingController(rootView: root)
        controller.safeAreaRegions = []

        let bounds = CGRect(origin: .zero, size: canvas)
        let window = UIWindow(frame: bounds)
        window.overrideUserInterfaceStyle = style
        window.traitOverrides.preferredContentSizeCategory = .large
        window.rootViewController = controller
        window.isHidden = false
        controller.view.frame = bounds
        controller.view.layoutIfNeeded()

        // Let onAppear work and the first layout pass settle
        RunLoop.main.run(until: Date().addingTimeInterval(0.25))

        let format = UIGraphicsImageRendererFormat()
        format.scale = scale
        format.opaque = true
        format.preferredRange = .standard

        // Package tests run without a host app, so there is no screen to
        // capture from. Rendering the layer tree works in that setting.
        let image = UIGraphicsImageRenderer(size: canvas, format: format).image { context in
            controller.view.layer.render(in: context.cgContext)
        }

        window.isHidden = true
        window.rootViewController = nil
        return image
    }

    // MARK: - Comparison

    /// RGBA bytes for an image, drawn into a known pixel format
    static func bytes(of image: CGImage) -> [UInt8]? {
        let width = image.width
        let height = image.height
        var data = [UInt8](repeating: 0, count: width * height * 4)
        let drawn = data.withUnsafeMutableBytes { buffer -> Bool in
            guard let context = CGContext(
                data: buffer.baseAddress,
                width: width,
                height: height,
                bitsPerComponent: 8,
                bytesPerRow: width * 4,
                space: CGColorSpace(name: CGColorSpace.sRGB)!,
                bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
            ) else { return false }
            context.draw(image, in: CGRect(x: 0, y: 0, width: width, height: height))
            return true
        }
        return drawn ? data : nil
    }

    /// The share of pixels that differ between two images, or nil when their sizes differ
    static func changedFraction(_ lhs: CGImage, _ rhs: CGImage) -> Double? {
        guard lhs.width == rhs.width, lhs.height == rhs.height,
              let a = bytes(of: lhs), let b = bytes(of: rhs) else { return nil }

        var changed = 0
        var index = 0
        while index < a.count {
            if abs(Int(a[index]) - Int(b[index])) > channelTolerance
                || abs(Int(a[index + 1]) - Int(b[index + 1])) > channelTolerance
                || abs(Int(a[index + 2]) - Int(b[index + 2])) > channelTolerance {
                changed += 1
            }
            index += 4
        }
        return Double(changed) / Double(lhs.width * lhs.height)
    }
}

// MARK: - Assertion

extension XCTestCase {
    /// Renders `content` in light and dark and compares each with its reference image.
    @MainActor
    func assertSnapshot<Content: View>(
        of content: Content,
        named name: String,
        file: StaticString = #filePath,
        line: UInt = #line
    ) {
        let appearances: [(UIUserInterfaceStyle, String)] = [(.light, "light"), (.dark, "dark")]

        for (style, suffix) in appearances {
            let fileName = "\(name).\(suffix).png"
            let referenceURL = Snapshot.directory.appendingPathComponent(fileName)

            guard let data = Snapshot.render(content, style: style).pngData(),
                  let actual = UIImage(data: data)?.cgImage else {
                XCTFail("Could not render \(fileName)", file: file, line: line)
                continue
            }

            let referenceExists = FileManager.default.fileExists(atPath: referenceURL.path)

            if Snapshot.isRecording || !referenceExists {
                do {
                    try FileManager.default.createDirectory(at: Snapshot.directory, withIntermediateDirectories: true)
                    try data.write(to: referenceURL)
                } catch {
                    XCTFail("Could not write \(fileName): \(error)", file: file, line: line)
                    continue
                }
                if !Snapshot.isRecording {
                    XCTFail("Recorded a new reference for \(fileName). Review it, then run again.", file: file, line: line)
                }
                continue
            }

            guard let reference = UIImage(contentsOfFile: referenceURL.path)?.cgImage else {
                XCTFail("Could not read the reference \(fileName)", file: file, line: line)
                continue
            }

            let fraction = Snapshot.changedFraction(reference, actual)
            if let fraction, fraction <= Snapshot.maxChangedFraction { continue }

            let attachment = XCTAttachment(data: data, uniformTypeIdentifier: "public.png")
            attachment.name = "actual-\(fileName)"
            attachment.lifetime = .keepAlways
            add(attachment)

            let failures = FileManager.default.temporaryDirectory
                .appendingPathComponent("PrismSnapshotFailures", isDirectory: true)
            try? FileManager.default.createDirectory(at: failures, withIntermediateDirectories: true)
            let failureURL = failures.appendingPathComponent(fileName)
            try? data.write(to: failureURL)

            let detail = fraction.map { String(format: "%.2f%% of pixels changed", $0 * 100) } ?? "the image size changed"
            XCTFail("\(fileName) does not match its reference: \(detail). Actual image: \(failureURL.path)", file: file, line: line)
        }
    }
}
