# ``Prism``

A SwiftUI design system: semantic tokens and components for iOS.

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

Every component has a reference page that covers its API, variants, states, accessibility behavior, and the tokens it uses.

## Topics

### Get started

- <doc:Introduction>
- <doc:Installation>

### Tokens

- ``Colors``
- ``Typography``
- ``Spacing``
- ``CornerRadius``
- ``IconSize``
- ``Shadows``
- ``Motion``
- ``PrismFonts``
- ``IconWeight``
- ``PDSTextScale``

### Actions

- <doc:Button>
- <doc:IconButton>
- <doc:ActionChip>
- <doc:Toggle>
- <doc:FilterBar>
- <doc:SelectMenu>

### Content

- <doc:Avatar>
- <doc:Badge>
- <doc:Icon>
- <doc:Media>
- <doc:PostCard>
- <doc:PostHeader>
- <doc:Comment>
- <doc:PostActions>
- <doc:ProfileHeader>
- <doc:StatTile>
- <doc:StoryRing>
- <doc:NotificationCell>
- <doc:ListCell>
- <doc:SectionHeader>
- <doc:Charts>

### Maps

- <doc:Map>
- <doc:MapCallout>
- <doc:PlaceCard>

### Navigation and input

- <doc:NavigationBar>
- <doc:SubNavigationBar>
- <doc:TextField>
- <doc:Composer>

### Feedback and status

- <doc:Banner>
- <doc:Toast>
- <doc:BottomSheet>
- <doc:PermissionPrompt>
- <doc:Progress>
- <doc:Skeleton>
- <doc:EmptyState>
