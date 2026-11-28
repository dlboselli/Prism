//
//  ComponentConveniences.swift
//  PrismExample
//
//  Initializers that build Prism components from the example app's
//  sample data models. They live here so the library stays free of
//  any particular data layer.
//

import Prism
import SwiftUI

// MARK: - PlaceData

extension PDSPlaceCard {
    init(place: PlaceData, subtitle: String? = nil, distance: String? = nil, onTap: (() -> Void)? = nil) {
        self.init(
            name: place.name,
            subtitle: subtitle,
            distance: distance,
            latitude: place.latitude,
            longitude: place.longitude,
            onTap: onTap
        )
    }
}

extension PlaceData {
    var marker: PDSMapMarker {
        PDSMapMarker(id: id, title: name, latitude: latitude, longitude: longitude)
    }
}

// MARK: - ProfileData Convenience

extension PDSProfileHeader {
    init(
        profile: ProfileData,
        postCount: Int = 0,
        primaryActionTitle: String? = "Follow",
        secondaryActionTitle: String? = "Message",
        onPrimaryAction: (() -> Void)? = nil,
        onSecondaryAction: (() -> Void)? = nil
    ) {
        self.init(
            name: profile.name,
            username: profile.username,
            initials: profile.name.split(separator: " ").prefix(2).compactMap(\.first).map(String.init).joined(),
            bio: profile.bio,
            isVerified: profile.isVerified,
            stats: [
                (value: "\(postCount)", label: postCount == 1 ? "Post" : "Posts"),
                (value: Self.abbreviated(profile.followerCount), label: "Followers"),
                (value: Self.abbreviated(profile.followingCount), label: "Following")
            ],
            primaryActionTitle: primaryActionTitle,
            secondaryActionTitle: secondaryActionTitle,
            onPrimaryAction: onPrimaryAction,
            onSecondaryAction: onSecondaryAction
        )
    }

    private static func abbreviated(_ count: Int) -> String {
        switch count {
        case 1_000_000...: return String(format: "%.1fM", Double(count) / 1_000_000)
        case 10_000...: return String(format: "%.1fK", Double(count) / 1_000)
        default: return "\(count)"
        }
    }
}

// MARK: - PostData Convenience

extension PDSPostCard {
    /// Builds a post card from sample data. Pass `isLiked` or `isSaved` to
    /// override the stored state, for screens that let people toggle them.
    init(
        post: PostData,
        isLiked: Bool? = nil,
        isSaved: Bool? = nil,
        onAuthorTap: (() -> Void)? = nil,
        onLike: (() -> Void)? = nil,
        onComment: (() -> Void)? = nil,
        onShare: (() -> Void)? = nil,
        onSave: (() -> Void)? = nil
    ) {
        let liked = isLiked ?? post.isLiked
        let storedLikes = post.reactions.reduce(0) { $0 + $1.count }
        // The stored total already counts the viewer when the post is liked
        let likeCount = storedLikes + (liked ? 1 : 0) - (post.isLiked ? 1 : 0)

        self.init(
            authorName: post.author.name,
            authorInitials: post.author.name.split(separator: " ").prefix(2).compactMap(\.first).map(String.init).joined(),
            isVerified: post.author.isVerified,
            timestamp: relativeTimeString(from: post.timestamp),
            content: post.content,
            mediaImage: post.mediaImages.first,
            likeCount: likeCount,
            commentCount: post.commentCount,
            shareCount: post.shareCount,
            isLiked: liked,
            isSaved: isSaved ?? post.isSaved,
            onAuthorTap: onAuthorTap,
            onLike: onLike,
            onComment: onComment,
            onShare: onShare,
            onSave: onSave
        )
    }
}
