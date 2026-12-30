// swift-tools-version: 6.0
// This is a Skip (https://skip.tools) package.
import PackageDescription

let package = Package(
    name: "skip-qrcode",
    defaultLocalization: "en",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "SkipQRCode", targets: ["SkipQRCode"]),
    ],
    dependencies: [

        .package(url: "https://github.com/skiptools/skip.git", from: "1.7.0"),
        .package(url: "https://github.com/skiptools/skip-ui.git", from: "1.70.0"),
        .package(url: "https://github.com/skiptools/skip-foundation.git", from: "1.5.0")
    ],
    targets: [
        .target(name: "SkipQRCode", dependencies: [
            .product(name: "SkipFoundation", package: "skip-foundation"),
            .product(name: "SkipUI", package: "skip-ui"),
        ], plugins: [.plugin(name: "skipstone", package: "skip")]),
        .testTarget(name: "SkipQRCodeTests", dependencies: [
            "SkipQRCode",
            .product(name: "SkipTest", package: "skip")
        ], plugins: [.plugin(name: "skipstone", package: "skip")]),
    ]
)

// When bridging for native apps, add SkipFuseUI dependency
if Context.environment["SKIP_BRIDGE"] ?? "0" != "0" {
    package.dependencies += [.package(url: "https://github.com/skiptools/skip-fuse-ui.git", from: "1.0.0")]
    package.targets.forEach({ target in
        target.dependencies += [.product(name: "SkipFuseUI", package: "skip-fuse-ui")]
    })
}
