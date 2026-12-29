// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SwiftElements",
    platforms: [.iOS(.v17)],
    products: [.library(name: "SwiftElements", targets: ["SwiftElements"])],
    targets: [.target(name: "SwiftElements")]
)
