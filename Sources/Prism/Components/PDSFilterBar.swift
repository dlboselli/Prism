//
//  PDSFilterBar.swift
//  Prism
//
//  Part of the Prism Design System (PDS)
//
//  A horizontally scrolling bar of selectable filter chips,
//  built on the action chip styles. Single selection.
//
//  Usage:
//  ```swift
//  @State private var filter = "all"
//
//  PDSFilterBar(
//      items: [
//          PDSFilterItem(id: "all", title: "All"),
//          PDSFilterItem(id: "places", title: "Places", icon: "mappin"),
//          PDSFilterItem(id: "people", title: "People", icon: "person")
//      ],
//      selection: $filter
//  )
//  ```
//

import SwiftUI

// MARK: - Filter Item

public struct PDSFilterItem: Identifiable {
    public let id: String
    public let title: String
    public let icon: String?

    public init(id: String, title: String, icon: String? = nil) {
        self.id = id
        self.title = title
        self.icon = icon
    }
}

// MARK: - PDSFilterBar

public struct PDSFilterBar: View {
    public let items: [PDSFilterItem]
    @Binding public var selection: String

    public init(
        items: [PDSFilterItem],
        selection: Binding<String>
    ) {
        self.items = items
        self._selection = selection
    }

    public var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Spacing.xs) {
                ForEach(items) { item in
                    Button(item.title) {
                        withAnimation(Motion.springSnappy) {
                            selection = item.id
                        }
                    }
                    .pdsActionChip(isSelected: selection == item.id, icon: item.icon)
                    .accessibilityAddTraits(selection == item.id ? [.isSelected] : [])
                }
            }
            .padding(.horizontal, Spacing.md)
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Filters")
    }
}

// MARK: - Preview

/// Preview content, also rendered by the snapshot tests.
struct PDSFilterBarPreview: View {
    var body: some View {
        struct FilterBarPreview: View {
            @State private var selection = "all"

            var body: some View {
                PDSFilterBar(
                    items: [
                        PDSFilterItem(id: "all", title: "All"),
                        PDSFilterItem(id: "places", title: "Places", icon: "mappin"),
                        PDSFilterItem(id: "people", title: "People", icon: "person"),
                        PDSFilterItem(id: "photos", title: "Photos", icon: "photo"),
                        PDSFilterItem(id: "videos", title: "Videos", icon: "video")
                    ],
                    selection: $selection
                )
                .padding(.vertical, Spacing.mdPlus)
                .background(Colors.backgroundSurface)
            }
        }

        return FilterBarPreview()
    }
}

#Preview {
    PDSFilterBarPreview()
}
