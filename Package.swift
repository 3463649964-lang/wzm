// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WZMOfflinePrototype",
    platforms: [.iOS(.v16)],
    products: [
        .executable(name: "WZMOfflinePrototype", targets: ["WZMOfflinePrototype"])
    ],
    targets: [
        .executableTarget(name: "WZMOfflinePrototype")
    ]
)

