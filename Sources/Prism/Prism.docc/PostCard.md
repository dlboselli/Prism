# Post Card

A full feed post in an outlined card, with an author header, body text, optional media, and an action row.

## Overview

``PDSPostCard`` composes three other components. ``PDSPostHeader`` shows the author and timestamp, ``PDSMedia`` holds the optional image at a 3:2 ratio, and ``PDSPostActions`` is the row of like, comment, share, and save buttons.

```swift
PDSPostCard(
    authorName: "Sarah Chen",
    authorInitials: "SC",
    timestamp: "1 hr. ago",
    content: "Morning walk on the beach.",
    likeCount: 85,
    commentCount: 12,
    isLiked: post.isLiked,
    onLike: { toggleLike() }
)
```

The card holds no state. Keep `isLiked`, `isSaved`, and the counts in your model and update them from the closures.

## API

`PDSPostCard(authorName:authorInitials:isVerified:timestamp:content:mediaImage:likeCount:commentCount:shareCount:isLiked:isSaved:onAuthorTap:onLike:onComment:onShare:onSave:)`

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `authorName` | `String` | required | Name shown in the header |
| `authorInitials` | `String?` | `nil` | Initials for the avatar. When `nil` the header uses the first two characters of the name |
| `isVerified` | `Bool` | `false` | Shows the verified badge beside the name |
| `timestamp` | `String` | required | Display text for the post time |
| `content` | `String` | required | Body text. It wraps and is not truncated |
| `mediaImage` | `String?` | `nil` | Name of an image asset, loaded with `Image(_:)`. No media is shown when `nil` |
| `likeCount` | `Int` | `0` | Count beside the like icon |
| `commentCount` | `Int` | `0` | Count beside the comment icon |
| `shareCount` | `Int` | `0` | Count beside the share icon |
| `isLiked` | `Bool` | `false` | Selected state of the like button |
| `isSaved` | `Bool` | `false` | Selected state of the save button |
| `onAuthorTap` | `(() -> Void)?` | `nil` | Called when the avatar or name is tapped |
| `onLike` | `(() -> Void)?` | `nil` | Called when like is tapped |
| `onComment` | `(() -> Void)?` | `nil` | Called when comment is tapped |
| `onShare` | `(() -> Void)?` | `nil` | Called when share is tapped |
| `onSave` | `(() -> Void)?` | `nil` | Called when save is tapped |

All four action buttons are always shown. A button whose closure is `nil` stays visible and does nothing when tapped. This includes save.

The card does not take an avatar URL, a remote media URL, or a handler for the header's more button. Compose ``PDSPostHeader``, ``PDSMedia``, and ``PDSPostActions`` yourself when you need those.

There are no variants or sizes.

## States

- **Liked.** `isLiked: true` switches the heart to its filled symbol and the icon and count to the primary colors.
- **Saved.** `isSaved: true` switches the bookmark to its filled symbol.
- **Zero counts.** A count of 0 is not shown. Counts of 10,000 and above are abbreviated, for example 12.5K.

There is no loading, disabled, or pressed state on the card itself.

## Accessibility

**VoiceOver.** The card sets no accessibility properties of its own, so its parts are read as separate elements in order: header, body text, media, then the action buttons. Each action button is labeled "Like", "Comment", "Share", or "Save" by ``PDSPostActions``, with the count as its value and the selected trait when liked or saved. The labels are fixed English strings.

Known gaps:

- There is no parameter for a media description. The image is exposed under whatever label SwiftUI derives from the asset name.
- The verified badge is drawn by ``PDSPostHeader``, which sets no label on it.

**Dynamic Type.** The body text uses `Typography.body3`, which scales, and it wraps without a line limit. The card has no fixed height. Action icons are a fixed 20 points.

**Appearance.** The background is `Colors.backgroundCard`, the outline is `Colors.separator`, and the text is `Colors.textPrimary`. All have light and dark values.

**Motion.** The card has no animation of its own. ``PDSPostActions`` applies a symbol replace transition when the like or save icon changes. That code does not check `accessibilityReduceMotion`.

**Touch target.** Each action button has a minimum height of 44 points and a minimum width of 28 points.

## Tokens used

- Color: `Colors.backgroundCard`, `Colors.separator`, `Colors.textPrimary`
- Type: `Typography.body3`
- Spacing: `Spacing.cardPadding`, `Spacing.sm`, `Spacing.xxs`
- Shape: `CornerRadius.card`, `CornerRadius.media`

## Topics

### Card

- ``PDSPostCard``
