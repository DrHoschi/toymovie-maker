// swift-tools-version: 5.9
import AppleProductTypes
import PackageDescription

let package = Package(
    name: "StopMotion",
    platforms: [.iOS("18.0")],
    products: [.iOSApplication(
        name: "StopMotion", targets: ["App"],
        bundleIdentifier: "de.drhoschi.stopmotion",
        displayVersion: "0.1", bundleVersion: "1",
        supportedDeviceFamilies: [.phone, .pad],
        supportedInterfaceOrientations: [.portrait, .landscapeLeft, .landscapeRight]
    )],
    targets: [.executableTarget(name: "App", path: "Sources",
        resources: [.copy("schema.sql")], linkerSettings: [.linkedLibrary("sqlite3")])]
)
