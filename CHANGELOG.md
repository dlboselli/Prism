# Changelog

Notable changes to Prism. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Reference pages for every component, published to GitHub Pages.
- Spacing half steps `xxxs`, `xxsPlus`, `xsPlus`, `smPlus`, and `mdPlus`, and motion tokens `pop`, `progress`, and `loopDuration`.
- `pdsGlass(in:tint:interactive:)`, which puts a view on a Liquid Glass surface.

### Changed

- The minimum iOS version is 26.
- The pieces that float above content use Liquid Glass: navigation bars, the sub navigation bar, toasts, banners, map callouts, the comment and message inputs, the bottom sheet's close button, and round buttons. Content components stay flat.
- Toggles use the system switch, tinted with the accent color.
- `PDSNavigationBar` has no background or divider, and the `pdsNavigationBar` modifier places the bar over the content, which scrolls beneath it.
- Bottom sheets use the system's background and corner radius.
- Banners follow light and dark appearance.
- Components use tokens for spacing, icon sizes, corner radii, and animation timings in place of literal values. Nothing changes visually.
- Text fields, the composer input, and the select menu use minimum heights, so they grow with Dynamic Type.
- `PDSPostCard` shows the save action only when `onSave` is set.
- The ring around a notification's type badge always matches the row background.

### Removed

- `PDSReactionBar` and `PDSReactionSummary`.
- The share action in `PDSPostActions` and `PDSPostCard`, with their `shareCount` and `onShare` parameters.
- The `showDivider` parameter of `PDSNavigationBar`, and `CornerRadius.sheet`.

### Fixed

- Reduce Motion: the indeterminate progress bar holds still, banners and the search bar's Cancel button cross-fade, and looping symbol effects stop.
- `PDSProgressSteps` no longer crashes when `steps` is empty or `currentStep` is past the last step.
- `PDSIcon.palette` no longer crashes on an empty color list.
- VoiceOver reads a notification's actor name once, and says "1 item" for a single count.
- Header comments in several components showed parameters that do not exist.

## [1.0.0] - 2026-11-28

First release.

- A Swift package with a token layer for color, typography, spacing, shape, elevation, and motion, and components built from it.
- The Inter typeface, bundled and registered on first use.
- An example app with a component gallery and a small social app: a home feed, a map, an activity feed, and a profile.
- Snapshot tests for 33 components in light and dark, and a GitHub Actions workflow that runs them and builds the example app.
- A DocC catalog, with a full reference page for Button.

[1.0.0]: https://github.com/dlboselli/Prism/releases/tag/v1.0.0
