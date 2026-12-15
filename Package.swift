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
        .package(url: "https://github.com/PassySRL/PassyCorePackage.git", exact: "1.0.57")
    ],
    targets: [
        .target(name: "PassyTKEDependencies",
                dependencies: ["PassyTKE",
                               .product(name: "PassyCore",
                                        package: "PassyCorePackage")]),
        .binaryTarget(name: "PassyTKE",
                      url: "https://github.com/PassySRL/PassyTKEPackage/releases/download/0.1.13/PassyTKE-0.1.13.xcframework.zip", checksum: "242c3dfa5f25e5969b43d648ac133cc89f2a7103ad665be83bce6d2abf0e2a50")
    ]
)
