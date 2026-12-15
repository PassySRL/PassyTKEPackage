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
                      url: "https://github.com/PassySRL/PassyTKEPackage/releases/download/0.1.10/PassyTKE-0.1.10.xcframework.zip", checksum: "622e1c2c9e004db93753643af853d9180f767edb0094381ad5db93c94a3f5231")
    ]
)
