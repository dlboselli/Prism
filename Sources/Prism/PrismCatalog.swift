//
//  PrismCatalog.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  The preview content of every component, by name. The snapshot tests
//  render these views, and the example app shows one on its own when it is
//  launched for a docs capture. Glass cannot be drawn by the snapshot tests,
//  so pictures of the glass components come from the running app.
//
//  This is tooling, not part of the design system's API. Import it with
//  `@_spi(Catalog) import Prism`.
//

import SwiftUI

@_spi(Catalog)
public enum PrismCatalog {
    /// Every name that `preview(_:)` accepts.
    public static let names: [String] = [
        "ActionChip",
        "Avatar",
        "Badge",
        "Banner",
        "BottomSheet",
        "Button",
        "Charts",
        "Comment",
        "Composer",
        "EmptyState",
        "FilterBar",
        "Icon",
        "IconButton",
        "ListCell",
        "MapCallout",
        "Media",
        "NavigationBar",
        "NotificationCell",
        "PermissionPrompt",
        "PostActions",
        "PostCard",
        "PostHeader",
        "ProfileHeader",
        "Progress",
        "SectionHeader",
        "SelectMenu",
        "Skeleton",
        "StatTile",
        "StoryRing",
        "SubNavigationBar",
        "TextField",
        "Toast",
        "Toggle",
    ]

    /// The preview content for a component, or an empty view for an unknown name.
    @MainActor @ViewBuilder
    public static func preview(_ name: String) -> some View {
        switch name {
        case "ActionChip": PDSActionChipPreview()
        case "Avatar": PDSAvatarPreview()
        case "Badge": PDSBadgePreview()
        case "Banner": PDSBannerPreview()
        case "BottomSheet": PDSBottomSheetPreview()
        case "Button": PDSButtonPreview()
        case "Charts": PDSChartsPreview()
        case "Comment": PDSCommentPreview()
        case "Composer": PDSComposerPreview()
        case "EmptyState": PDSEmptyStatePreview()
        case "FilterBar": PDSFilterBarPreview()
        case "Icon": PDSIconPreview()
        case "IconButton": PDSIconButtonPreview()
        case "ListCell": PDSListCellPreview()
        case "MapCallout": PDSMapCalloutPreview()
        case "Media": PDSMediaPreview()
        case "NavigationBar": PDSNavigationBarPreview()
        case "NotificationCell": PDSNotificationCellPreview()
        case "PermissionPrompt": PDSPermissionPromptPreview()
        case "PostActions": PDSPostActionsPreview()
        case "PostCard": PDSPostCardPreview()
        case "PostHeader": PDSPostHeaderPreview()
        case "ProfileHeader": PDSProfileHeaderPreview()
        case "Progress": PDSProgressPreview()
        case "SectionHeader": PDSSectionHeaderPreview()
        case "SelectMenu": PDSSelectMenuPreview()
        case "Skeleton": PDSSkeletonPreview()
        case "StatTile": PDSStatTilePreview()
        case "StoryRing": PDSStoryRingPreview()
        case "SubNavigationBar": PDSSubNavigationBarPreview()
        case "TextField": PDSTextFieldPreview()
        case "Toast": PDSToastPreview()
        case "Toggle": PDSTogglePreview()
        default: EmptyView()
        }
    }
}
