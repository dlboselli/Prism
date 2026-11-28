# Comment

A comment row with the author's avatar and name, a timestamp, text, an optional image, and like and reply actions.

## Overview

``PDSComment`` lays out one comment. It holds no state. Pass `isLiked` and `likeCount` from your model and update them in the callbacks. The timestamp is a string you format yourself.

```swift
PDSComment(
    authorName: "John Doe",
    authorInitials: "JD",
    text: "Great post!",
    timestamp: "2h",
    likeCount: 5,
    onLike: { toggleLike() },
    onReply: { startReply() }
)
```

Use ``PDSCommentThread`` to show a comment with its replies indented below it.

```swift
PDSCommentThread(
    comment: parent,
    replies: replies,
    showReplies: isExpanded,
    onToggleReplies: { isExpanded.toggle() }
)
```

## API

``PDSComment`` is `init(authorName:authorURL:authorInitials:text:image:timestamp:isVerified:likeCount:isLiked:onLike:onReply:onAuthorTap:)`.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `authorName` | `String` | Required | The name shown above the text |
| `authorURL` | `URL?` | `nil` | The avatar image |
| `authorInitials` | `String?` | `nil` | The avatar fallback. Defaults to the first two characters of `authorName` |
| `text` | `String` | Required | The comment body. Hidden when empty |
| `image` | `Image?` | `nil` | An attachment under the text, cropped to at most 200 points tall |
| `timestamp` | `String` | Required | The time shown after the name |
| `isVerified` | `Bool` | `false` | A seal symbol after the name |
| `likeCount` | `Int` | `0` | The number beside the heart, shown when above zero |
| `isLiked` | `Bool` | `false` | A filled heart in `Colors.negative` |
| `onLike` | `(() -> Void)?` | `nil` | Runs when the heart is tapped |
| `onReply` | `(() -> Void)?` | `nil` | Runs when Reply is tapped |
| `onAuthorTap` | `(() -> Void)?` | `nil` | Runs when the avatar or the name is tapped |

### Comment thread

``PDSCommentThread`` is `init(comment:replies:showReplies:onToggleReplies:)`. No parameter has a default.

| Parameter | Type | What it controls |
|---|---|---|
| `comment` | `PDSComment` | The parent comment |
| `replies` | `[PDSComment]` | The replies, indented 44 points |
| `showReplies` | `Bool` | Whether the replies are drawn |
| `onToggleReplies` | `(() -> Void)?` | Runs when the toggle under the parent is tapped |

The thread does not store whether it is expanded. Keep that in your own state and flip it in `onToggleReplies`. When `replies` is empty there is no toggle.

## States

- **Liked.** `isLiked` swaps the outline heart in `Colors.iconSecondary` for a filled heart in `Colors.negative`.
- **Verified.** `isVerified` adds a seal after the name.
- **Replies.** The toggle reads "View 3 replies" when collapsed, with "reply" for a count of one, and "Hide replies" when expanded.
- **No text.** An empty `text` hides the body, for a comment that is only an image.

The like, reply, and author buttons are always drawn. A `nil` callback leaves a button that does nothing.

## Accessibility

**VoiceOver.** The like button is labeled "Like" or "Unlike" and gives the count as its value, such as "5 likes". The reply button reads "Reply" and the name is a button that reads the author's name. Known gaps:

- The avatar is a second button for the same action as the name. The code sets no label on it.
- The verified seal has no label set.
- The dot between the name and the timestamp is not hidden.
- The image attachment has no label, and there is no parameter to give it one.
- The row is not grouped, so each part is a separate stop.

**Dynamic Type.** The name uses `Typography.body4Link`, the text `body4`, and the timestamp and actions `caption2`. All of them scale. The comment text wraps to as many lines as it needs and is never truncated, and there is no fixed height around text. The 32 point avatar and the icons are fixed sizes. The dot separator has no `Typography` style applied.

**Appearance.** Colors are semantic tokens with light and dark values. The check mark inside the verified seal is a literal white.

**Motion.** There is no animation. A like changes the heart without a transition.

**Touch target.** The like and reply buttons are a 14 point icon with caption text and no extra padding, well below the 44 point minimum that Apple recommends.

## Tokens used

- Color: `Colors.textPrimary`, `textSecondary`, `textAccent`, `iconSecondary`, `accent`, `negative`
- Type: `Typography.body4Link`, `body4`, `caption2`, `caption2Emphasized`, and `PDSTextScale.compact` for line spacing and vertical padding
- Spacing: `Spacing.xxs`, `sm`, `md`
- Shape: `CornerRadius.large`
- Icon size: `IconSize.xSmall`, `small`

## Topics

### Views

- ``PDSComment``
- ``PDSCommentThread``
