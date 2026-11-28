# Reaction Bar

Reaction counts, a reaction picker, reactor avatars, and the like, comment, share, and save row for a post.

## Overview

``PDSReactionBar`` is the summary row under a post. It shows up to three reaction pills, each an emoji with its count, then the comment and share counts at the trailing edge. Build its data with ``PDSReactionSummary``.

```swift
PDSReactionBar(
    summary: PDSReactionSummary(reactions: [.like: 12, .love: 5]),
    commentCount: 8,
    shareCount: 3,
    userReaction: .like,
    onReactionsTap: { showReactions() },
    onCommentsTap: { showComments() }
)
```

``PDSPostActions`` is the row of icon buttons a person taps to act on the post.

```swift
PDSPostActions(
    isLiked: isLiked,
    likeCount: 128,
    commentCount: 12,
    shareCount: 3,
    onLike: { isLiked.toggle() },
    onComment: { showComments() },
    onShare: { share() },
    onSave: { save() }
)
```

The file also has ``PDSReactionPicker``, a capsule of the six reactions, and ``PDSReactionAvatars``, a small avatar stack with an overflow count.

## API

### PDSReactionBar

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `summary` | ``PDSReactionSummary`` | required | The reaction counts and optional reactor names |
| `commentCount` | `Int` | `0` | The "N comments" text. Hidden at 0 |
| `shareCount` | `Int` | `0` | The "N shares" text. Hidden at 0 |
| `userReaction` | ``PDSReactionType``? | `nil` | Which pill is highlighted as the viewer's own |
| `onReactionsTap` | `(() -> Void)?` | `nil` | Called when the reaction group is tapped |
| `onCommentsTap` | `(() -> Void)?` | `nil` | Called when the comment count is tapped |
| `onSharesTap` | `(() -> Void)?` | `nil` | Called when the share count is tapped |

The pills are the three reactions with the highest counts. Reactions with equal counts have no defined order. If `summary.topReactors` is not empty, the first two names follow the pills, with "and N others" when more people reacted.

### PDSReactionSummary and PDSReactorInfo

`PDSReactionSummary(reactions:topReactors:)` takes a `[PDSReactionType: Int]` dictionary and an optional array of ``PDSReactorInfo``, which defaults to empty. It computes `totalCount`, `sortedReactions`, and `topThreeReactions`.

`PDSReactorInfo(name:url:initials:)` describes one person. All three arguments are required, and `url` and `initials` may be nil.

### PDSPostActions

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `isLiked` | `Bool` | `false` | Filled heart and primary colors |
| `likeCount` | `Int` | `0` | The count beside the heart. Hidden at 0 |
| `commentCount` | `Int` | `0` | The count beside the comment icon. Hidden at 0 |
| `shareCount` | `Int` | `0` | The count beside the share icon. Hidden at 0 |
| `isSaved` | `Bool` | `false` | Filled bookmark and primary color |
| `onLike` | `() -> Void` | required | Called when like is tapped |
| `onComment` | `() -> Void` | required | Called when comment is tapped |
| `onShare` | `() -> Void` | required | Called when share is tapped |
| `onSave` | `(() -> Void)?` | `nil` | Shows the save button at the trailing edge when set |

Counts of 10,000 and above are shortened, such as "12.9K" and "1.2M". The view does not hold state. Toggle `isLiked` and `isSaved` yourself in the closures.

### PDSReactionPicker

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `onSelect` | `(PDSReactionType) -> Void` | required | Called with the reaction that was tapped |
| `onCustomEmoji` | `((String) -> Void)?` | `nil` | Shows a plus button when set, and is called with an emoji typed on the emoji keyboard |

The picker draws its own capsule background and shadow. It does not present or dismiss itself. Show it from your own gesture or overlay.

The plus button relies on ``EmojiTextField``, a hidden `UITextField` wrapper that asks for the emoji keyboard. Both ``EmojiTextField`` and ``EmojiUITextField`` are public.

### PDSReactionAvatars

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `reactors` | `[PDSReactorInfo]` | required | The people to show |
| `totalCount` | `Int` | required | The full number of reactors, used for the "+N" text |
| `maxVisible` | `Int` | `3` | How many avatars to draw |
| `borderColor` | `Color` | `Colors.backgroundSurface` | The ring around each avatar. Match it to the background |
| `onTap` | `(() -> Void)?` | `nil` | Called when the stack is tapped |

Only each reactor's `url` is used. A reactor with no URL shows the placeholder avatar, and `initials` is ignored. The "+N" text is `totalCount` minus `maxVisible`.

## Variants

``PDSReactionType`` has six cases. The raw value is the emoji and `name` is the VoiceOver label used by the picker.

| Case | Emoji | Name |
|---|---|---|
| `.like` | 👍 | Like |
| `.love` | ❤️ | Love |
| `.laugh` | 😂 | Laugh |
| `.wow` | 😮 | Wow |
| `.sad` | 😢 | Sad |
| `.celebrate` | 🎉 | Celebrate |

## States

- **Own reaction.** The pill that matches `userReaction` uses `Colors.accentSubtle` behind it and `Colors.textAccent` for its count. Other pills use `Colors.backgroundSubtle` and `Colors.textSecondary`.
- **Empty.** The reaction group is hidden when the total is 0, and each count is hidden at 0. With everything at 0 the bar is an empty padded row.
- **Liked and saved.** In ``PDSPostActions``, `isLiked` and `isSaved` switch to the filled symbol and to `Colors.iconPrimary`. The like count also switches to `Colors.textPrimary`.
- **Hover.** In ``PDSReactionPicker``, a reaction under a pointer grows from 28 to 40 pt and scales to 120 percent. This uses `onHover`, so it responds to a pointer and has no effect on touch.

## Accessibility

**VoiceOver.**

- ``PDSPostActions`` is fully labeled. Each button has the label "Like", "Comment", "Share", or "Save", the full count as its value, and the selected trait when `isLiked` or `isSaved` is true.
- ``PDSReactionPicker`` labels each reaction with its name and labels the plus button "More reactions". Known gap: the hidden emoji text field is not hidden from accessibility and has no label.
- ``PDSReactionBar`` reads the reaction group as one button labeled "N reactions". Known gaps: the label leaves out the reactor names, the count for each emoji, and which reaction is the viewer's own, and it reads "1 reactions" for a single reaction. The comment and share counts read their text.
- ``PDSReactionAvatars`` is a button with no accessibility label. Known gap: the avatars carry no names, so the only readable content is the "+N" text when it is present.

Every tappable area in ``PDSReactionBar`` and ``PDSReactionAvatars`` is a button even when its closure is nil.

**Dynamic Type.** Counts and names use `Typography` styles and scale. Emoji and symbols use fixed point sizes and do not scale. The post action buttons have a 44 pt minimum height and grow with their text. Pills use `fixedSize()`, so they do not truncate. The comment and share counts are limited to one line.

**Appearance.** Colors are semantic tokens with light and dark values. The picker shadow uses `Colors.shadowMedium` with a literal radius and offset.

**Motion.** The picker hover effect animates with `Motion.pop`, a spring with overshoot, and does not check Reduce Motion. The heart and bookmark in ``PDSPostActions`` declare a symbol replace content transition, which runs when you change `isLiked` or `isSaved` inside an animation. It does not check Reduce Motion either. Nothing loops.

**Touch target.** Post action buttons are at least 44 pt tall and 28 pt wide. The buttons in ``PDSReactionBar`` have no minimum size, so their height is one line of caption text plus the pill padding. Picker reactions are 28 pt glyphs with no added frame.

## Tokens used

- Color: `Colors.textPrimary`, `Colors.textSecondary`, `Colors.textAccent`, `Colors.iconPrimary`, `Colors.iconSecondary`, `Colors.accentSubtle`, `Colors.backgroundSubtle`, `Colors.backgroundCard`, `Colors.backgroundSurface`, `Colors.shadowMedium`
- Type: `Typography.caption1`, `Typography.caption1Emphasized`
- Spacing: `Spacing.xxs`, `Spacing.xs`, `Spacing.xsPlus`, `Spacing.sm`, `Spacing.md`, `Spacing.lg`, `Spacing.cardPadding`
- Icon size: `IconSize.small`, `IconSize.cardAction`
- Motion: `Motion.pop`

## Topics

### Views

- ``PDSReactionBar``
- ``PDSPostActions``
- ``PDSReactionPicker``
- ``PDSReactionAvatars``

### Data

- ``PDSReactionType``
- ``PDSReactionSummary``
- ``PDSReactorInfo``

### Emoji input

- ``EmojiTextField``
- ``EmojiUITextField``
