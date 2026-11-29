//
//  ComponentSnapshotTests.swift
//  PrismTests
//
//  One snapshot test per component, in light and dark. Each test renders
//  the component's own preview content, so previews and references cannot
//  drift apart.
//
//  PDSMap and PDSPlaceCard are not covered: both draw live MapKit tiles,
//  which load over the network and differ from run to run.
//
//  Liquid Glass and the system switch's thumb do not appear in these images.
//  The tests draw the layer tree without a screen, and glass is drawn by the
//  system's compositor. The references still catch changes to layout, text,
//  and color in the glass components. Pictures of the glass itself come from
//  the running example app: see docs-site/capture.sh.
//

import XCTest
@testable import Prism

@MainActor
final class ComponentSnapshotTests: XCTestCase {
    func testActionChip() {
        assertSnapshot(of: PDSActionChipPreview(), named: "PDSActionChip")
    }

    func testAvatar() {
        assertSnapshot(of: PDSAvatarPreview(), named: "PDSAvatar")
    }

    func testBadge() {
        assertSnapshot(of: PDSBadgePreview(), named: "PDSBadge")
    }

    func testBanner() {
        assertSnapshot(of: PDSBannerPreview(), named: "PDSBanner")
    }

    func testBottomSheet() {
        assertSnapshot(of: PDSBottomSheetPreview(), named: "PDSBottomSheet")
    }

    func testButton() {
        assertSnapshot(of: PDSButtonPreview(), named: "PDSButton")
    }

    func testCharts() {
        assertSnapshot(of: PDSChartsPreview(), named: "PDSCharts")
    }

    func testComment() {
        assertSnapshot(of: PDSCommentPreview(), named: "PDSComment")
    }

    func testComposer() {
        assertSnapshot(of: PDSComposerPreview(), named: "PDSComposer")
    }

    func testEmptyState() {
        assertSnapshot(of: PDSEmptyStatePreview(), named: "PDSEmptyState")
    }

    func testFilterBar() {
        assertSnapshot(of: PDSFilterBarPreview(), named: "PDSFilterBar")
    }

    func testIcon() {
        assertSnapshot(of: PDSIconPreview(), named: "PDSIcon")
    }

    func testIconButton() {
        assertSnapshot(of: PDSIconButtonPreview(), named: "PDSIconButton")
    }

    func testListCell() {
        assertSnapshot(of: PDSListCellPreview(), named: "PDSListCell")
    }

    func testMapCallout() {
        assertSnapshot(of: PDSMapCalloutPreview(), named: "PDSMapCallout")
    }

    func testMedia() {
        assertSnapshot(of: PDSMediaPreview(), named: "PDSMedia")
    }

    func testNavigationBar() {
        assertSnapshot(of: PDSNavigationBarPreview(), named: "PDSNavigationBar")
    }

    func testNotificationCell() {
        assertSnapshot(of: PDSNotificationCellPreview(), named: "PDSNotificationCell")
    }

    func testPermissionPrompt() {
        assertSnapshot(of: PDSPermissionPromptPreview(), named: "PDSPermissionPrompt")
    }

    func testPostCard() {
        assertSnapshot(of: PDSPostCardPreview(), named: "PDSPostCard")
    }

    func testPostHeader() {
        assertSnapshot(of: PDSPostHeaderPreview(), named: "PDSPostHeader")
    }

    func testProfileHeader() {
        assertSnapshot(of: PDSProfileHeaderPreview(), named: "PDSProfileHeader")
    }

    func testProgress() {
        assertSnapshot(of: PDSProgressPreview(), named: "PDSProgress")
    }

    func testPostActions() {
        assertSnapshot(of: PDSPostActionsPreview(), named: "PDSPostActions")
    }

    func testSectionHeader() {
        assertSnapshot(of: PDSSectionHeaderPreview(), named: "PDSSectionHeader")
    }

    func testSelectMenu() {
        assertSnapshot(of: PDSSelectMenuPreview(), named: "PDSSelectMenu")
    }

    func testSkeleton() {
        assertSnapshot(of: PDSSkeletonPreview(), named: "PDSSkeleton")
    }

    func testStatTile() {
        assertSnapshot(of: PDSStatTilePreview(), named: "PDSStatTile")
    }

    func testStoryRing() {
        assertSnapshot(of: PDSStoryRingPreview(), named: "PDSStoryRing")
    }

    func testSubNavigationBar() {
        assertSnapshot(of: PDSSubNavigationBarPreview(), named: "PDSSubNavigationBar")
    }

    func testTextField() {
        assertSnapshot(of: PDSTextFieldPreview(), named: "PDSTextField")
    }

    func testToast() {
        assertSnapshot(of: PDSToastPreview(), named: "PDSToast")
    }

    func testToggle() {
        assertSnapshot(of: PDSTogglePreview(), named: "PDSToggle")
    }
}
