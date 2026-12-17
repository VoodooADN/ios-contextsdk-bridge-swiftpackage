// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: Constants.bridgeName,
    platforms: [.iOS("14.0")],
    products: [
        .library(
            name: Constants.bridgeName,
            targets: [Constants.bridgeTargetName]
        )
    ],
    targets: [
        // ADNContextSDKBridge links ContextSDKVoodoo, and a binary target cannot
        // declare a dependency: this target brings both into the app.
        .target(
            name: Constants.bridgeTargetName,
            dependencies: [
                .target(name: Constants.bridgeName),
                .target(name: Constants.contextSDKName)
            ],
            path: "Sources/\(Constants.bridgeTargetName)"
        ),
        .binaryTarget(
            name: Constants.bridgeName,
            url: Constants.bridgeURL,
            checksum: Constants.bridgeChecksum
        ),
        .binaryTarget(
            name: Constants.contextSDKName,
            url: Constants.contextSDKURL,
            checksum: Constants.contextSDKChecksum
        )
    ]
)

enum Constants {
    static var bridgeName: String { "ADNContextSDKBridge" }
    static var bridgeTargetName: String { "ADNContextSDKBridgeTarget" }
    static var bridgeURL: String { "https://framework.voodoo-adn.com/adncontextsdkbridge/ios/1.7.1/ADNContextSDKBridge.zip" }
    static var bridgeChecksum: String { "3704bc7768ef0372091620e80b9774f5ef75decdf0b7df07c21ee5a5bca8c5ab" }
    static var contextSDKName: String { "ContextSDKVoodoo" }
    static var contextSDKURL: String { "https://framework.voodoo-adn.com/contextsdk/ios/5.17.1/ContextSDKVoodoo.zip" }
    static var contextSDKChecksum: String { "8355e45a6d01dab2596c04a628ed1934c05df63933357ec6ec05d6b5ae2b3f80" }
}
