// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "PassyTKEPackage",
    platforms: [.iOS("15.6"), .watchOS("10.6"), .macCatalyst("15.6")],
    products: [
        .library(name: "PassyTKE",
                 targets: ["PassyTKEDependencies"])
    ],
    dependencies: [
        .package(url: "https://github.com/PassySRL/PassyCorePackage.git", exact: "1.0.56")
    ],
    targets: [
        .target(name: "PassyTKEDependencies",
                dependencies: ["PassyTKE",
                               .product(name: "PassyCore",
                                        package: "PassyCorePackage")]),
        .binaryTarget(name: "PassyTKE",
                      url: "https://github.com/PassySRL/PassyTKEPackage/releases/download/0.1.12/PassyTKE-0.1.12.xcframework.zip", checksum: "6613ec6ab11d867895d8a6d37efa4fc548b358bfe74dd25dd79718dbb761dde5")
    ]
)
