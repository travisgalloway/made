// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "MadeNative",
    platforms: [
        .macOS(.v26),
        .iOS(.v26)
    ],
    products: [
        .library(
            name: "MadeCore",
            targets: ["MadeCore"]
        ),
        .executable(
            name: "MadeApp",
            targets: ["MadeApp"]
        ),
        .executable(
            name: "MadeKernelService",
            targets: ["MadeKernelService"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/nicklockwood/Euclid.git", from: "0.10.12"),
        .package(url: "https://github.com/SecondMouseAU/OCCTSwift.git", from: "4.0.1")
    ],
    targets: [
        .target(
            name: "MadeCore",
            dependencies: [
                .product(name: "Euclid", package: "Euclid"),
                .product(name: "OCCTSwift", package: "OCCTSwift")
            ],
            path: "Sources/MadeCore",
            resources: [
                .process("Viewport/Shaders.metal"),
                .copy("Licenses/Resources"),
                .copy("Scripting/ScriptingResources")
            ]
        ),
        .executableTarget(
            name: "MadeApp",
            dependencies: ["MadeCore"],
            path: "Sources/MadeApp"
        ),
        .executableTarget(
            name: "MadeKernelService",
            dependencies: ["MadeCore"],
            path: "Sources/MadeKernelService"
        ),
        .testTarget(
            name: "MadeCoreTests",
            dependencies: ["MadeCore"],
            path: "Tests/MadeCoreTests",
            resources: [
                .copy("Fixtures"),
                .copy("Resources")
            ]
        ),
        .testTarget(
            name: "MadeAppTests",
            dependencies: ["MadeApp", "MadeCore"],
            path: "Tests/MadeAppTests"
        )
    ]
)
