# Composer

Four text inputs for writing: a text area, a comment input, a message input, and a compose sheet.

@Metadata {
    @TitleHeading("Navigation and input")
}

## Overview

@TabNavigator {
    @Tab("Preview") {
        ![A text area with a character count, and an inline comment input with an avatar.](composer-preview)
    }

    @Tab("Usage") {
        ```swift
        @State private var draft = ""

        PDSMessageInput(
            text: $draft,
            onSend: {
                send(draft)
                draft = ""
            },
            leadingActions: [
                .init(icon: "plus.circle.fill", label: "Add attachment", action: { showPicker() })
            ]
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

`PDSComposer.swift` holds four separate views. Each one binds to a `String` that you own. None of them clears the text after a submit, so reset the binding in your own handler.

Use ``PDSTextArea`` inside a form, ``PDSCommentInput`` under a post, ``PDSMessageInput`` at the bottom of a chat, and ``PDSComposeSheet`` as the content of a `sheet`.

## API

### PDSTextArea

A labeled multi-line field built on `TextEditor`.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `label` | `String?` | `nil` | Text above the field |
| `placeholder` | `String` | `""` | Text shown while the field is empty |
| `text` | `Binding<String>` | Required | The text being edited |
| `helpText` | `String?` | `nil` | A caption below the field |
| `errorText` | `String?` | `nil` | An error line below the field. Replaces `helpText` and turns the label and border red |
| `maxLength` | `Int?` | `nil` | Shows a character counter. The limit is not enforced |
| `minHeight` | `CGFloat` | `100` | Minimum height of the editor |

### PDSCommentInput

A Liquid Glass capsule field with an optional avatar. A send button appears when the text is not empty.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `placeholder` | `String` | `"Write a comment..."` | Text shown while the field is empty |
| `text` | `Binding<String>` | Required | The text being edited |
| `avatarInitials` | `String?` | `nil` | Shows a 36 point initials avatar before the field |
| `onSubmit` | `(() -> Void)?` | `nil` | Called from the send button and from the keyboard submit |

### PDSMessageInput

A Liquid Glass capsule field with action buttons. Leading actions sit outside the capsule. Trailing actions sit inside it and are replaced by the send button once there is text.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `text` | `Binding<String>` | Required | The text being edited |
| `placeholder` | `String` | `"Message"` | Text shown while the field is empty |
| `onSend` | `() -> Void` | Required | Called from the send button |
| `leadingActions` | `[PDSInputAction]` | `[]` | Buttons before the field |
| `trailingActions` | `[PDSInputAction]` | `[]` | Buttons inside the field, shown only while it is empty |

``PDSMessageInput/PDSInputAction`` takes `icon` (an SF Symbol name), an optional `label` for VoiceOver, and an `action`.

### PDSComposeSheet

A `NavigationStack` with an author row, a text field, a Cancel button, and a submit button.

| Parameter | Type | Default | What it controls |
|---|---|---|---|
| `text` | `Binding<String>` | Required | The text being edited |
| `isPresented` | `Binding<Bool>` | Required | Set to `false` by Cancel and after a submit |
| `title` | `String` | `"New Post"` | Navigation title |
| `placeholder` | `String` | `"What's on your mind?"` | Text shown while the field is empty |
| `authorName` | `String` | Required | Name beside the avatar |
| `avatarInitials` | `String?` | `nil` | Avatar initials. Falls back to the first two characters of `authorName` |
| `submitLabel` | `String` | `"Post"` | Title of the submit button |
| `onSubmit` | `() -> Void` | Required | Called before the sheet is dismissed |

## States

- **Empty.** The placeholder shows. The comment input has no send button, the message input shows its trailing actions, and the compose sheet disables its submit button.
- **Focused.** The text area border goes from 1 point to 2 points and uses `Colors.textInputActiveInnerBorder`. The compose sheet focuses its field when it appears.
- **Error.** With `errorText` set, the text area label and border use `Colors.negative` and the error line shows with a warning symbol.
- **Over limit.** When the count passes `maxLength`, the counter, label, and border use `Colors.negative`. Typing is not blocked.

There is no disabled or loading state.

## Accessibility

**VoiceOver.** Both send buttons have the label "Send". A message input action reads its `label`, so pass a `label` for every action. The text area's label, placeholder, and character counter are read as text. An error is shown as text with a symbol, so it does not depend on color alone. "Send" and "Cancel" are fixed English strings.

**Dynamic Type.** All text uses `Typography` styles or `Typography.Fonts`, which scale with the user's setting. Heights are minimums: 100 points for the text area, 36 for the two capsule fields, 200 for the compose sheet field. The capsule fields grow up to five lines. Symbols and the comment avatar are fixed sizes and do not scale.

**Appearance.** Colors are semantic tokens with light and dark values. The send symbol and the leading action symbols are white on `Colors.accent`.

**Motion.** There is no animation in this file. The send button and trailing actions appear and disappear without a transition.

**Touch target.** The send button is a 24 point symbol, trailing actions are 20 points, and leading actions are 28 points.

## Tokens used

- Color: `Colors.textPrimary`, `textSecondary`, `textPlaceholder`, `negative`, `accent`, `iconSecondary`, `backgroundCard`, `backgroundSurface`, `textInputActiveInnerBorder`, `textInputInactiveInnerBorder`
- Type: `Typography.body2`, `body3`, `caption1`, `headline4Emphasized`, `Typography.Fonts.body1`, `Typography.Fonts.body3`
- Spacing: `Spacing.xxs`, `xxsPlus`, `xs`, `sm`, `md`
- Shape: `CornerRadius.small`, `IconSize.large`, `xLarge`, `xxLarge`

## Topics

### Inputs

- ``PDSTextArea``
- ``PDSCommentInput``
- ``PDSMessageInput``
- ``PDSComposeSheet``

### Supporting types

- ``PDSMessageInput/PDSInputAction``
