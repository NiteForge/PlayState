# Changelog

All notable changes to **PlayState Reforged** are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- **Reforged Edition (`v2.81.0`)**: Extracted into a standalone NiteForge repository with modern SDK-style `net462` build, `build.ps1` local sync & `.pext` packager, GitHub Actions CI, and NiteForge Reforged branding.
### Fixed
- **Lifecycle & Hook Cleanup**: Added `Dispose()` override to unhook `HwndSource`, unsubscribe `Settings.PropertyChanged`, and dispose the background controller timer on shutdown; added null-check for `HwndSource.FromHwnd()`.
- **Updated Help URL**: Pointed first-run notification help link to `NiteForge/PlayState`.

### Removed
- Removed unused/dead files (`PlayState.sln`, `app.xaml`, and unused `Shared/PluginsCommon` files).