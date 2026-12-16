# ADNContextSDKBridge

`ADNContextSDKBridge` gives a public Objective-C interface to **ContextSDK**, for use with the Voodoo ADN SDK.

This repository holds the Swift package of each release. The release workflow of the bridge writes `Package.swift` and `Sources/`: do not edit them by hand.

## Installation

### Swift Package Manager

Pick a version from the tags of this repository and pin it.

In Xcode: **File > Add Package Dependencies…**, enter `https://github.com/VoodooADN/ios-contextsdk-bridge-swiftpackage.git`, set the dependency rule to **Exact Version**, and add the `ADNContextSDKBridge` product to your app target.

In a `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/VoodooADN/ios-contextsdk-bridge-swiftpackage.git", exact: "<version>")
],
targets: [
    .target(
        name: "YourTarget",
        dependencies: [
            .product(name: "ADNContextSDKBridge", package: "ios-contextsdk-bridge-swiftpackage")
        ]
    )
]
```

The `ADNContextSDKBridge` product also brings `ContextSDKVoodoo`, at the version that the bridge was built with. Do not add `ContextSDKVoodoo` yourself.

The minimum iOS version is the one of the bridge podspec (iOS 14.0 today).

## Usage

```swift
import ADNContextSDKBridge

ContextSDKBridge.initializeSDK(licenseKey: "<your ContextSDK license key>", delay: 150)

ContextSDKBridge.getGoldenSignalsAsync(trigger: "<event>", bidId: "<bid id>") { signals in
    // use the golden signals
}
```
