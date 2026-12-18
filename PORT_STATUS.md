# iOS 12 port status

Target device: iPhone 6 (arm64)
Target OS: iOS 12.5.7
Package layout: rootful
Jailbreak environment: Freya (runtime/bootstrap compatibility still needs device verification)

## What this repository currently changes

- Theos target is set to iOS 12.0 and arm64 only.
- The package is rootful and the firmware dependency is restricted to iOS 12.x.
- The preference bundle no longer uses `UIImage systemImageNamed:` for its respring item.
- A GitHub Actions workflow is included to build and publish a DEB artifact.

## Important: this is not yet a verified functional iOS 12 port

The original `Tweak.xm` is written around iOS 16 Control Center internals. It hooks
classes such as `CCUIModularControlCenterOverlayViewController`,
`CCUIModuleCollectionViewController`, and other private Control Center classes
whose availability and behavior on iOS 12 have not been established here.

The tweak also uses APIs introduced after iOS 12, including:
- SF Symbols APIs (`UIImageSymbolConfiguration`, `+[UIImage systemImageNamed:...]`)
- iOS 13 material blur styles
- `UISheetPresentationController` (iOS 15+)

Setting `TARGET` to iOS 12 only changes the minimum deployment target. It does
not backport these APIs or replace the iOS 16 private Control Center architecture.
The CI workflow can expose compiler/build errors and produce a package only if
the source compiles with the selected Theos SDK. A successfully built DEB is
not proof that the tweak will load or work on iOS 12.

## Required next porting work

1. Replace the iOS 16 Control Center hook points with iOS 12 equivalents.
2. Add runtime-safe wrappers/fallbacks for SF Symbols and modern blur styles.
3. Replace the iOS 15 sheet presentation path with an iOS 12-compatible controller.
4. Verify all private selectors and module lifecycle behavior on a real iOS 12.5.7 device.
5. Confirm Freya's injection substrate and package dependencies on-device.
6. Test install, Control Center open/close, module expansion, edit mode, respring, and removal.

Do not install a CI-generated DEB on a primary device until those runtime checks pass.
