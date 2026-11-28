# ``Prism``

A SwiftUI design system: semantic tokens and 35 components for iOS.

## Overview

Prism has two layers. Tokens name every color, type style, spacing step, corner radius, icon size, shadow, and animation curve. Components are built only from those tokens, so they follow light and dark appearance and Dynamic Type without extra work.

Add the package, import it, and use a component:

```swift
import Prism
import SwiftUI

struct SaveBar: View {
    var body: some View {
        Button("Save") { }
            .pdsButton(size: .large, width: .fullWidth)
            .padding(Spacing.pagePadding)
            .background(Colors.backgroundSurface)
    }
}
```

The Inter typeface ships inside the package and registers itself the first time a typography style is used. See ``PrismFonts`` if you need the faces earlier than that.

<doc:Button> is the reference page for one component, written in full. It is the model for documenting the rest.

## Topics

### Tokens

- ``Colors``
- ``Typography``
- ``Spacing``
- ``CornerRadius``
- ``IconSize``
- ``Shadows``
- ``Motion``
- ``PrismFonts``

### Component reference

- <doc:Button>

### Actions

- ``PDSButtonStyle``
- ``PDSIconOnlyButtonStyle``
- ``PDSIconButtonStyle``
- ``PDSActionChipStyle``
- ``PDSToggleStyle``

### Content

- ``PDSAvatar``
- ``PDSBadge``
- ``PDSIcon``
- ``PDSMedia``
- ``PDSPostCard``
- ``PDSPostHeader``
- ``PDSComment``
- ``PDSReactionBar``
- ``PDSProfileHeader``
- ``PDSStatTile``
- ``PDSStoryRing``
- ``PDSNotificationCell``
- ``PDSSectionHeader``
- ``PDSEmptyState``
- ``PDSSkeleton``

### Maps

- ``PDSMap``
- ``PDSMapCallout``
- ``PDSPlaceCard``

### Navigation and input

- ``PDSNavigationBar``
- ``PDSSubNavigationBar``
- ``PDSFilterBar``
- ``PDSTextField``
- ``PDSSelectMenu``

### Feedback

- ``PDSBanner``
- ``PDSToast``
- ``PDSBottomSheetModifier``
- ``PDSPermissionPrompt``
- ``PDSProgressBar``
