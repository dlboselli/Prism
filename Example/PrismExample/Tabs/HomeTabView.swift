//
//  HomeTabView.swift
//  Prism
//
//  Home feed built from PDSStoryRing, PDSPostCard, and sample data.
//  The empty state stays reachable through Prototype Settings.
//

import Prism
import SwiftUI

struct HomeTabView: View {
    @AppStorage(PrototypeSettings.showHomeFeed) private var showHomeFeed = true
    @State private var likedPostIDs: Set<String> = Set(samplePosts.filter(\.isLiked).map(\.id))
    @State private var savedPostIDs: Set<String> = Set(samplePosts.filter(\.isSaved).map(\.id))

    var body: some View {
        if showHomeFeed {
            feed
        } else {
            PDSEmptyState(
                icon: "house.fill",
                title: "No posts yet",
                message: "Your feed will appear here"
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Colors.backgroundSurface)
        }
    }

    // MARK: - Feed

    private var feed: some View {
        ScrollView {
            LazyVStack(spacing: Spacing.stackGap) {
                stories

                ForEach(samplePosts) { post in
                    PDSPostCard(
                        post: post,
                        isLiked: likedPostIDs.contains(post.id),
                        isSaved: savedPostIDs.contains(post.id),
                        onLike: { toggle(post.id, in: $likedPostIDs) },
                        onSave: { toggle(post.id, in: $savedPostIDs) }
                    )
                }
            }
            .padding(.horizontal, Spacing.pagePadding)
            .padding(.bottom, Spacing.stackGap)
        }
        .pdsSurfaceBackground()
    }

    // MARK: - Stories

    private var stories: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: Spacing.md) {
                ForEach(sampleStories) { story in
                    PDSStoryRing(
                        initials: initials(for: story.author.name),
                        name: firstName(of: story.author.name),
                        isViewed: story.isViewed
                    )
                }
            }
            .padding(.horizontal, Spacing.pagePadding)
            .padding(.vertical, Spacing.xs)
        }
        // Run to the screen edges so the row scrolls under the page padding
        .padding(.horizontal, -Spacing.pagePadding)
    }

    // MARK: - Helpers

    private func toggle(_ id: String, in set: Binding<Set<String>>) {
        withAnimation(Motion.quick) {
            if set.wrappedValue.contains(id) {
                set.wrappedValue.remove(id)
            } else {
                set.wrappedValue.insert(id)
            }
        }
    }

    private func initials(for name: String) -> String {
        name.split(separator: " ").prefix(2).compactMap(\.first).map(String.init).joined()
    }

    private func firstName(of name: String) -> String {
        name.split(separator: " ").first.map(String.init) ?? name
    }
}

#Preview {
    NavigationStack {
        HomeTabView()
    }
}
