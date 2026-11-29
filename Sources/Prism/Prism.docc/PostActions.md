# Post Actions

The like, comment, and save row for a post, with a reaction picker and reactor avatars.

@Metadata {
    @TitleHeading("Content")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![Two rows of post actions with like, comment, and save, and a reaction picker with six emoji.](postactions-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSPostActions(
            isLiked: isLiked,
            likeCount: 128,
            commentCount: 12,
            onLike: { isLiked.toggle() },
            onComment: { showComments() },
            onSave: { save() }
        )
        ```
    }

    @Tab("Install") {
        ```swift
        dependencies: [
            .package(url: "https://github.com/dlboselli/Prism.git", from: "1.0.0")
        ]
        ```
    }
}

``PDSPostActions`` is the row of icon buttons a person taps to act on a post. It shows like and comment with their counts, and a save button at the trailing edge when you ask for one.

The file also has ``PDSReactionPicker``, a capsule of the six reactions, and ``PDSReactionAvatars``, a small avatar stack with an overflow count.

## API

### PDSPostActions

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `isLiked` | `Bool` | `false` | Filled heart and primary colors |
| `likeCount` | `Int` | `0` | The count beside the heart. Hidden at 0 |
| `commentCount` | `Int` | `0` | The count beside the comment icon. Hidden at 0 |
| `isSaved` | `Bool` | `false` | Filled bookmark and primary color |
| `onLike` | `() -> Void` | required | Called when like is tapped |
| `onComment` | `() -> Void` | required | Called when comment is tapped |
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

`PDSReactorInfo(name:url:initials:)` describes one person. All three arguments are required, and `url` and `initials` may be nil.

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

- **Empty.** Each count is hidden at 0.
- **Liked and saved.** In ``PDSPostActions``, `isLiked` and `isSaved` switch to the filled symbol and to `Colors.iconPrimary`. The like count also switches to `Colors.textPrimary`.
- **Hover.** In ``PDSReactionPicker``, a reaction under a pointer grows from 28 to 40 pt and scales to 120 percent. This uses `onHover`, so it responds to a pointer and has no effect on touch.

## Accessibility

**VoiceOver.**

- ``PDSPostActions`` is fully labeled. Each button has the label "Like", "Comment", or "Save", the full count as its value, and the selected trait when `isLiked` or `isSaved` is true.
- ``PDSReactionPicker`` labels each reaction with its name and labels the plus button "More reactions".
- ``PDSReactionAvatars`` is a button that reads the "+N" text when it is present.

**Dynamic Type.** Counts and names use `Typography` styles and scale. Emoji and symbols use fixed point sizes and do not scale. The post action buttons have a 44 pt minimum height and grow with their text.

**Appearance.** Colors are semantic tokens with light and dark values. The picker shadow uses `Colors.shadowMedium` with its own radius and offset.

**Motion.** The picker hover effect animates with `Motion.pop`, a spring with overshoot. The heart and bookmark in ``PDSPostActions`` declare a symbol replace content transition, which runs when you change `isLiked` or `isSaved` inside an animation. Nothing loops.

**Touch target.** Post action buttons are at least 44 pt tall and 28 pt wide. Picker reactions are 28 pt glyphs.

## Tokens used

- Color: `Colors.textPrimary`, `Colors.textSecondary`, `Colors.iconPrimary`, `Colors.iconSecondary`, `Colors.backgroundCard`, `Colors.backgroundSurface`, `Colors.shadowMedium`
- Type: `Typography.caption1`, `Typography.caption1Emphasized`
- Spacing: `Spacing.xxs`, `Spacing.xs`, `Spacing.xsPlus`, `Spacing.sm`, `Spacing.md`, `Spacing.lg`, `Spacing.cardPadding`
- Icon size: `IconSize.small`, `IconSize.cardAction`
- Motion: `Motion.pop`

## Topics

### Views

- ``PDSPostActions``
- ``PDSReactionPicker``
- ``PDSReactionAvatars``

### Data

- ``PDSReactionType``
- ``PDSReactorInfo``

### Emoji input

- ``EmojiTextField``
- ``EmojiUITextField``
