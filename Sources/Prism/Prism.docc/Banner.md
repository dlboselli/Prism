# Banner

A brief message that appears over content to confirm the result of an action.

@Metadata {
    @TitleHeading("Feedback and status")
}

## Overview

@TabNavigator {
    @Tab("Usage") {
        ```swift
        FeedView()
            .pdsBanner(
                message: "Post deleted",
                actionText: "Undo",
                action: { restorePost() },
                isPresented: $showBanner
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

A banner is a Liquid Glass card at the bottom or top edge of a view. It shows a message with an optional icon or avatar and an optional action. By default it dismisses itself after three seconds, and it can be swiped away.

To show banners from code without a binding per message, own a ``PDSBannerManager`` and wrap your content in a ``PDSBannerContainer``.

```swift
struct UploadScreen: View {
    @State private var banners = PDSBannerManager()

    var body: some View {
        PDSBannerContainer(manager: banners) {
            Button("Upload") {
                banners.show("Photo uploaded", type: .success)
            }
        }
    }
}
```

## API

Present a banner with `pdsBanner(message:type:icon:avatarURL:avatarInitials:actionText:action:isPresented:autoDismissAfter:position:)`. The modifier applies ``PDSBannerModifier``, which lays a ``PDSBanner`` over the view 16 points from the chosen edge. ``PDSBanner`` has the same parameters if you want to place it yourself.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `message` | `String` | Required | The text, limited to two lines |
| `type` | ``PDSBannerType`` | `.neutral` | The default icon and its color |
| `icon` | `String?` | `nil` | An SF Symbol name that replaces the type's icon, drawn in `Colors.iconPrimary` |
| `avatarURL` | `URL?` | `nil` | A small avatar shown in place of the icon |
| `avatarInitials` | `String?` | `nil` | An initials avatar, used when there is no URL |
| `actionText` | `String?` | `nil` | The title of a trailing text button |
| `action` | `(() -> Void)?` | `nil` | Runs when the action button is tapped. The banner then dismisses |
| `isPresented` | `Binding<Bool>` | Required | Shows and hides the banner |
| `autoDismissAfter` | `TimeInterval?` | `3.0` | Seconds before the banner dismisses itself. `nil` keeps it on screen |
| `position` | ``PDSBannerPosition`` | `.bottom` | The edge it appears at, `.top` or `.bottom` |

### Manager

``PDSBannerManager`` is an observable class that holds the current banner's content.

- `show(_:type:icon:avatarURL:avatarInitials:actionText:action:position:)` sets the content and presents the banner. Only the message is required.
- `hide()` dismisses it.
- `performAction()` runs the stored action and then hides the banner.

``PDSBannerContainer`` takes `init(manager:autoDismissAfter:content:)`. The dismiss delay is set on the container, with a default of `3.0`, and applies to every banner the manager shows.

## Variants

| Type | Icon | Icon color |
|---|---|---|
| `.neutral` | None | |
| `.success` | `checkmark.circle.fill` | `Colors.positive` |
| `.error` | `exclamationmark.circle.fill` | `Colors.negative` |
| `.warning` | `exclamationmark.triangle.fill` | `Colors.warning` |

The glass and the text color are the same for every type. Only the icon changes.

## States

- **Auto dismiss.** A timer starts when the banner appears.
- **Swipe.** Dragging the banner more than 50 points toward its edge dismisses it. A shorter drag returns it to its place.
- **Action.** Tapping the action button runs `action` and dismisses the banner.

## Accessibility

**VoiceOver.** The message is read as text and the action is a button with its title. The type icon is hidden, so write the message so it states the result. Pass `autoDismissAfter: nil` for anything the user must read or act on.

**Dynamic Type.** The message uses `Typography.body3` and the action uses `Typography.button3`, which scale with the user's setting. There is no fixed height. The message is limited to two lines, so long text truncates at large sizes. The icon is a fixed 18 points.

**Appearance.** Text and icon colors are semantic tokens with light and dark values, so the banner follows the appearance. The system draws the glass and adapts it to the Reduce Transparency and Increase Contrast settings.

**Motion.** The banner slides in from its edge and fades, and leaves the same way. The file animates these changes with `Motion.move` and `Motion.collapse`, which are short springs. The code checks `accessibilityReduceMotion`. When it is on, the transition is a fade with no slide. A drag still moves the banner with the finger.

## Tokens used

- Color: `Colors.textPrimary`, `iconPrimary`, `textAccent`, `positive`, `negative`, `warning`
- Type: `Typography.body3`, `button3`
- Spacing: `Spacing.sm`, `smPlus`, `md`
- Shape: `CornerRadius.card`
- Motion: `Motion.move`, `Motion.collapse`

## Topics

### Views

- ``PDSBanner``
- ``PDSBannerModifier``
- ``PDSBannerContainer``

### Manager

- ``PDSBannerManager``

### Options

- ``PDSBannerType``
- ``PDSBannerPosition``
