// swift-tools-version:6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SwiftPygmentsPublishPlugin",
    platforms: [.macOS(.v12)],
    products: [
        // Products define the executables and libraries produced by a package, and make them visible to other packages.
        .library(
            name: "SwiftPygmentsPublishPlugin",
            targets: ["SwiftPygmentsPublishPlugin"]),
    ],
    dependencies: [
        // Dependencies declare other packages that this package depends on.
        // .package(url: /* package url */, from: "1.0.0"),
        .package(url: "https://github.com/dannys42-contrib/SwiftPygments.git", branch: "main"),
        .package(url: "https://github.com/johnsundell/publish.git", from: "0.9.0"),
    ],
    targets: [
        // Targets are the basic building blocks of a package. A target can define a module or a test suite.
        // Targets can depend on other targets in this package, and on products in packages which this package depends on.
        .target(
            name: "SwiftPygmentsPublishPlugin",
            dependencies: ["SwiftPygments", .product(name: "Publish", package: "publish")]),
        .testTarget(
            name: "SwiftPygmentsPublishPluginTests",
            dependencies: ["SwiftPygmentsPublishPlugin", "SwiftPygments"]),
    ]
)
