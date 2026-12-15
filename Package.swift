// swift-tools-version:5.10
import PackageDescription

let package = Package(
    name: "SwiftWindowsToolchainCheck",
    targets: [
        .executableTarget(name: "hello"),
        .executableTarget(name: "hello-foundation"),
        .target(name: "AccessLib"),
        .executableTarget(name: "access-check", dependencies: ["AccessLib"]),
    ]
)
