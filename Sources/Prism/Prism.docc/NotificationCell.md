# Notification Cell

A row for one activity notification, with the actor's avatar, a type badge, a message, a timestamp, and optional thumbnail and action buttons.

## Overview

``PDSNotificationCell`` is a full width row. The avatar sits at the leading edge with a small colored badge that shows the notification type. The message, timestamp, and any action buttons stack beside it. The whole row is one button that calls `onTap`.

```swift
PDSNotificationCell(
    type: .like,
    actorName: "John Doe",
    actorInitials: "JD",
    message: "John Doe liked your photo.",
    timestamp: "2h",
    onTap: { openPost() }
)
```

Only `message` is drawn as text. Include the actor's name in it. When `message` starts with `actorName`, that part of the message is set in semibold.

Add buttons for notifications that need an answer:

```swift
PDSNotificationCell(
    type: .followRequest,
    actorName: "Sarah Wilson",
    message: "Sarah Wilson requested to follow you.",
    timestamp: "5m",
    actionButtons: [
        PDSNotificationAction(title: "Accept", isPrimary: true) { accept() },
        PDSNotificationAction(title: "Decline") { decline() }
    ]
)
```

The cell draws no separator. Place your own between rows.

## API

### PDSNotificationCell

`PDSNotificationCell(type:actorName:actorURL:actorInitials:message:timestamp:isRead:thumbnailURL:thumbnailImage:actionButtons:badgeBorderColor:onTap:onActorTap:)`

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `type` | ``PDSNotificationType`` | required | Icon and color of the badge on the avatar |
| `actorName` | `String` | required | Used for the semibold prefix, the avatar fallback, and the VoiceOver label |
| `actorURL` | `URL?` | `nil` | Remote avatar image |
| `actorInitials` | `String?` | `nil` | Avatar initials. When `nil` the first two characters of `actorName` are used |
| `message` | `String` | required | The notification text, up to three lines |
| `timestamp` | `String` | required | Display text for the time |
| `isRead` | `Bool` | `false` | Hides the unread dot when true |
| `thumbnailURL` | `URL?` | `nil` | Remote 44 point thumbnail at the trailing edge |
| `thumbnailImage` | `String?` | `nil` | Asset name for the thumbnail. Takes priority over `thumbnailURL` |
| `actionButtons` | `[PDSNotificationAction]?` | `nil` | Buttons shown under the timestamp |
| `badgeBorderColor` | `Color?` | `nil` | Ring color around the type badge. See the note below |
| `onTap` | `(() -> Void)?` | `nil` | Called when the row is tapped |
| `onActorTap` | `(() -> Void)?` | `nil` | Called when the avatar is tapped |

When `badgeBorderColor` is `nil` the ring is `Colors.backgroundSurface` for a read cell and `Colors.backgroundCard` for an unread cell. The row background is `Colors.backgroundSurface` in both cases, so in dark appearance the default ring on an unread cell does not match the row. Pass a color to match the background you place the cell on.

### PDSNotificationAction

`PDSNotificationAction(title:isPrimary:action:)`

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `title` | `String` | required | Button label |
| `isPrimary` | `Bool` | `false` | Primary button variant when true, secondary when false |
| `action` | `() -> Void` | required | Called when the button is tapped |

Action buttons use `pdsButton(variant:context:size:)` at the `.small` size. See <doc:Button>.

## Variants

``PDSNotificationType`` sets the badge symbol and fill color. Each case exposes them as `icon` and `color`.

| Case | Symbol | Color |
|---|---|---|
| `.like` | `heart.fill` | `Colors.negative` |
| `.comment` | `bubble.left.fill` | `Colors.accent` |
| `.follow` | `person.badge.plus.fill` | `Colors.accent` |
| `.mention` | `at` | `Colors.accent` |
| `.share` | `arrowshape.turn.up.right.fill` | `Colors.positive` |
| `.reply` | `arrowshape.turn.up.left.fill` | `Colors.accent` |
| `.tag` | `tag.fill` | `Colors.warning` |
| `.followRequest` | `person.2.fill` | `Colors.accent` |
| `.birthday` | `gift.fill` | `Colors.warning` |
| `.reminder` | `clock.fill` | `Colors.accent` |
| `.invite` | `person.3.fill` | `Colors.accent` |
| `.eventInvite` | `calendar` | `Colors.warning` |
| `.custom(icon:color:)` | The symbol you pass | The color you pass |

## States

- **Unread.** The default. An 8 point `Colors.activeDot` circle shows beside the message.
- **Read.** `isRead: true` removes the dot. Text and background do not change.
- **Thumbnail loading.** A remote thumbnail shows `Colors.backgroundSubtle` until the image arrives, and keeps that fill if loading fails.

There is no disabled state and no custom pressed style. The row is a `Button` with the `.plain` style.

## Accessibility

**VoiceOver.** The row combines its children into one element. The label is `actorName`, then `message`, then a comma and `timestamp`. The value is "Unread" when `isRead` is false and empty otherwise. The unread dot is hidden.

Known gaps:

- The label joins `actorName` and `message`. When `message` already starts with the name, which the semibold styling expects, VoiceOver reads the name twice.
- The avatar button and the action buttons sit inside the combined element. The code adds no named accessibility actions for them, so check with VoiceOver that `onActorTap` and each action can be reached.
- The notification type is shown only by the badge icon and color. It is not part of the label.
- "Unread" is a fixed English string.

**Dynamic Type.** The message, timestamp, and action button labels use type styles anchored to system text styles. The row has no fixed height and grows with its text. The message is limited to three lines. The type badge is a fixed 20 points, its icon 10 points, and the thumbnail 44 points.

**Appearance.** Text, background, dot, and badge fills use semantic tokens with light and dark values. The badge icon is a fixed white.

**Motion.** The cell has no animation of its own. The action buttons have the press feedback described in <doc:Button>.

**Touch target.** Action buttons use the small size, which is 28 points tall at minimum and under the 44 point minimum that Apple recommends.

## Tokens used

- Color: `Colors.textPrimary`, `Colors.textSecondary`, `Colors.backgroundSurface`, `Colors.backgroundCard`, `Colors.backgroundSubtle`, `Colors.activeDot`, `Colors.accent`, `Colors.negative`, `Colors.positive`, `Colors.warning`
- Type: `Typography.body4`, `Typography.body4Link`, `Typography.caption2`, `PDSTextScale.compact`
- Spacing: `Spacing.xxs`, `Spacing.xs`, `Spacing.sm`, `Spacing.md`
- Shape: `CornerRadius.small`

## Topics

### Cell

- ``PDSNotificationCell``

### Options

- ``PDSNotificationType``
- ``PDSNotificationAction``
