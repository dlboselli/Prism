# Changelog

Notable changes to Prism. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Reference pages for all 35 components, published to GitHub Pages.
- Spacing half steps `xxxs`, `xxsPlus`, `xsPlus`, `smPlus`, and `mdPlus`, and motion tokens `pop`, `progress`, and `loopDuration`.

### Changed

- Components use tokens for spacing, icon sizes, corner radii, and animation timings in place of literal values. Nothing changes visually.
- Text fields, the composer input, and the select menu use minimum heights, so they grow with Dynamic Type.
- `PDSPostCard` shows the save action only when `onSave` is set.
- The ring around a notification's type badge always matches the row background.

### Fixed

- Reduce Motion: the indeterminate progress bar holds still, banners and the search bar's Cancel button cross-fade, and looping symbol effects stop.
- `PDSProgressSteps` no longer crashes when `steps` is empty or `currentStep` is past the last step.
- `PDSIcon.palette` no longer crashes on an empty color list.
- VoiceOver reads a notification's actor name once, and says "1 reaction" and "1 item" for single counts.
- Header comments in several components showed parameters that do not exist.

## [1.0.0] - 2026-11-28

First release.

- A Swift package with a token layer for color, typography, spacing, shape, elevation, and motion, and 35 components built from it.
- The Inter typeface, bundled and registered on first use.
- An example app with a component gallery and a small social app: a home feed, a map, an activity feed, and a profile.
- Snapshot tests for 33 components in light and dark, and a GitHub Actions workflow that runs them and builds the example app.
- A DocC catalog, with a full reference page for Button.

[1.0.0]: https://github.com/dlboselli/Prism/releases/tag/v1.0.0
