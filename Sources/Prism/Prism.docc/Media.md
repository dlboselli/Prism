# Media

A container that holds an image or any view at a fixed aspect ratio with rounded corners.

@Metadata {
    @TitleHeading("Content")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![A media placeholder in a 16 by 9 frame.](media-preview)
    }

    @Tab("Usage") {
        ```swift
        PDSMedia(ratio: .ratio4x5) {
            Image("beach")
                .resizable()
        }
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

``PDSMedia`` takes the width its parent offers, sets its height from the ratio, scales its content to fill that frame, and clips the result to a rounded rectangle.

Three wrappers cover the common cases. ``PDSMediaImage`` takes an `Image` or an SF Symbol name. ``PDSAsyncMedia`` loads a remote image and shows loading and failure states. ``PDSMediaPlaceholder`` shows an icon on a neutral fill when there is nothing to display.

```swift
PDSAsyncMedia(url: post.imageURL, ratio: .ratio1x1)
```

## API

### PDSMedia

`PDSMedia(ratio:cornerRadius:contentMode:content:)`

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `ratio` | ``PDSMediaRatio`` | `.ratio16x9` | Width to height ratio of the frame |
| `cornerRadius` | `CGFloat` | `CornerRadius.media` | Radius of the continuous rounded clip |
| `contentMode` | ``PDSMediaContentMode`` | `.fill` | Not used in this version |
| `content` | `() -> Content` | required | The view to show. Pass a resizable image |

The body always applies `scaledToFill()`, so the content fills the frame.

### PDSMediaImage

`PDSMediaImage(_:ratio:cornerRadius:)` takes an `Image`. `PDSMediaImage(systemName:ratio:cornerRadius:)` takes an SF Symbol name. Both make the image resizable and place it in a ``PDSMedia``. `ratio` and `cornerRadius` have the same defaults as above.

### PDSAsyncMedia

`PDSAsyncMedia(url:ratio:cornerRadius:)` loads `url` with `AsyncImage`. `url` is a `URL?` and is required. `ratio` and `cornerRadius` have the same defaults as above.

### PDSMediaPlaceholder

`PDSMediaPlaceholder(ratio:cornerRadius:icon:)` shows an SF Symbol centered on `Colors.backgroundSubtle`. `icon` is a `String` and defaults to `"photo"`.

## Ratios

| Case | Ratio | Typical use |
|---|---|---|
| `.ratio16x9` | 16:9 | Widescreen video |
| `.ratio3x2` | 3:2 | Classic photography |
| `.ratio4x3` | 4:3 | Standard monitor |
| `.ratio5x4` | 5:4 | Large format |
| `.ratio1x1` | 1:1 | Square |
| `.ratio4x5` | 4:5 | Portrait photo |
| `.ratio3x5` | 3:5 | Tall portrait |
| `.ratio9x16` | 9:16 | Vertical video and stories |
| `.custom(width:height:)` | width divided by height | Anything else |

`PDSMediaRatio.allCases` returns the eight fixed ratios and leaves out `.custom`. Each case has an `aspectRatio` value and a `label` string such as `"16:9"`. The label of a custom ratio truncates each number to an integer.

## States

Only ``PDSAsyncMedia`` has states.

- **Loading.** A `Colors.backgroundSubtle` fill with a system `ProgressView` tinted `Colors.iconSecondary`.
- **Loaded.** The image, scaled to fill the frame.
- **Failed.** A `Colors.backgroundSubtle` fill with a `photo` symbol at `IconSize.hero`.

A `nil` URL stays in the loading state. There is no retry.

## Accessibility

**VoiceOver.** ``PDSMedia`` sets no accessibility properties, so whatever its content exposes is what VoiceOver reads. ``PDSMediaPlaceholder`` is one element with the fixed English label "Media placeholder".

Add `accessibilityLabel(_:)` at the call site for meaningful images, or `accessibilityHidden(true)` for decorative ones.

**Dynamic Type.** There is no text. The placeholder and failure icons are a fixed 32 points and do not scale.

**Appearance.** The placeholder fill and icons use `Colors.backgroundSubtle` and `Colors.iconSecondary`, which have light and dark values.

**Motion.** The only movement is the system `ProgressView` spinner while a remote image loads. The image appears without a transition.

## Tokens used

- Color: `Colors.backgroundSubtle`, `Colors.iconSecondary`
- Shape: `CornerRadius.media`, `IconSize.hero`

## Topics

### Containers

- ``PDSMedia``
- ``PDSMediaImage``
- ``PDSAsyncMedia``
- ``PDSMediaPlaceholder``

### Options

- ``PDSMediaRatio``
- ``PDSMediaContentMode``
