# Contributing to Prism

Thanks for your interest. Prism is a design system prototype, so contributions are held to the same bar as the existing library.

## Building

Clone the repository and open `Example/PrismExample.xcodeproj` in Xcode 26 or later. Select the PrismExample scheme and run. The app depends on the package at the repository root, so library changes show up in it straight away. There is no configuration step.

## Testing

```bash
xcodebuild test -scheme Prism -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
```

Each component has a snapshot test that renders its preview in light and dark. A new component needs a test in `Tests/PrismTests/ComponentSnapshotTests.swift`. Its first run records the reference images and fails once, so the images get looked at before they are committed. After an intended visual change, record again by adding `TEST_RUNNER_PRISM_RECORD_SNAPSHOTS=1` in front of the same command, and include the updated images in your change.

## The bar for components

Every component, new or changed, should ship with:

- **Tokens only.** Colors, type, spacing, radii, shadows, and motion come from `Sources/Prism/Tokens`. No hardcoded values.
- **Both appearances.** Verify in light and dark. The gallery's appearance switcher makes this quick.
- **Dynamic Type.** Text uses `Typography` styles, which scale automatically. Check layouts at accessibility sizes.
- **VoiceOver.** Icon-only controls get labels, composite views combine into sensible elements, decorative visuals are hidden, selected states carry traits.
- **Reduce Motion.** Looping or decorative animation must honor the setting.
- **A gallery entry.** Add or update the component's detail view in the example app so every variant and state is visible.
- **A snapshot test.** See Testing above.
- **A reference page.** Add or update `Sources/Prism/Prism.docc/<Name>.md`, following the Button page, and link it from `Prism.md`. State known gaps plainly.
- **A public API.** Mark the type, its initializer, and anything a caller sets as `public`.

## Conventions

Match the existing code: one component per file named `PDS<Name>.swift`, a header comment with a usage example, MARK sections, and a `PDS<Name>Preview` view shown by a `#Preview`. Use the Observation framework for shared state. Sample content belongs in `Example/PrismExample/Data`, and the library never depends on it. Note user-facing changes in `CHANGELOG.md`.

## Conduct

Be kind and constructive. Harassment or personal attacks are not welcome, and maintainers may close or remove contributions and contributors that cross that line.
