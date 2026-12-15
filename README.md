# PassyTKE

PassyTKE provides services for TKE elevator status, history, user access, and notification settings.

## Requirements

- iOS 15.6, Mac Catalyst 15.6, or watchOS 10.6 and later.
- A Passy environment with TKE enabled. TKE realtime updates are available on iOS and Mac Catalyst. Use HTTP requests on watchOS.
- Swift Package Manager resolves the exact PassyCore version declared for this release.

## Install in Xcode

1. Choose **File → Add Package Dependencies** and paste the package URL from the release details.
2. Select the version for your integration and add the `PassyTKE` product to your app target.
3. Use `import PassyTKE` in Swift files that call the TKE services.

If the app also declares Core directly, use a version requirement that includes the Core version shown in the release details.

See the [integration guide](Documentation/Integration.md) for setup and an elevator status request.

## Release details

- Package URL `https://github.com/PassySRL/PassyTKEPackage.git`
- SwiftPM version [0.1.13](https://github.com/PassySRL/PassyTKEPackage/releases/tag/0.1.13)
- Requires [PassyCorePackage 1.0.57](https://github.com/PassySRL/PassyCorePackage/releases/tag/1.0.57) exactly
