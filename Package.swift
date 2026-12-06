// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Paiement",
    platforms: [.iOS(.v14),.macOS(.v14)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "Paiement",
            targets: ["Paiement"]
        ),
    ],
    dependencies: [
        // Dependencies declare other packages that this package depends on.
        .package(url: "http://github.com/oliveware/Semantex", branch: "main"),
        .package(url: "http://github.com/oliveware/Caxosca", branch: "main")

    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "Paiement",
            dependencies:["Semantex", "Caxosca"]
        ),

    ]
)
