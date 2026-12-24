// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CogX",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .executable(name: "CogX", targets: ["CogX"])
    ],
    targets: [
        .executableTarget(
            name: "CogX",
            path: ".",
            exclude: [
                "README.md",
                "project.yml"
            ]
        )
    ]
)
