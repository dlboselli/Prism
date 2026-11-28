//
//  ProfileTabView.swift
//  Prism
//
//  The signed-in user's profile, built from PDSProfileHeader,
//  PDSSectionHeader, PDSPostCard, and sample data. The empty state
//  stays reachable through Prototype Settings.
//

import Prism
import SwiftUI

struct ProfileTabView: View {
    @AppStorage(PrototypeSettings.showProfileContent) private var showProfileContent = true

    private let profile = sampleCurrentUser

    private var posts: [PostData] {
        samplePosts.filter { $0.author.id == profile.id }
    }

    var body: some View {
        if showProfileContent {
            content
        } else {
            PDSEmptyState(
                icon: "person.fill",
                title: "Set up your profile",
                message: "Manage your account"
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Colors.backgroundSurface)
        }
    }

    // MARK: - Content

    private var content: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                PDSProfileHeader(
                    profile: profile,
                    postCount: posts.count,
                    primaryActionTitle: "Edit profile",
                    secondaryActionTitle: "Share profile"
                )

                PDSSectionHeader("Posts")
                    .padding(.top, Spacing.xs)

                if posts.isEmpty {
                    PDSEmptyState(
                        icon: "square.and.pencil",
                        title: "No posts yet",
                        message: "Posts you share will appear here"
                    )
                    .padding(.vertical, Spacing.xxl)
                } else {
                    VStack(spacing: Spacing.stackGap) {
                        ForEach(posts) { post in
                            PDSPostCard(post: post)
                        }
                    }
                    .padding(.horizontal, Spacing.pagePadding)
                    .padding(.bottom, Spacing.stackGap)
                }
            }
        }
        .pdsSurfaceBackground()
    }
}

#Preview {
    NavigationStack {
        ProfileTabView()
    }
}
