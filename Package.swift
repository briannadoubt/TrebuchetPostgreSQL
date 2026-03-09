// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "TrebuchetPostgreSQL",
    platforms: [
        .macOS(.v15),
        .iOS(.v17),
        .tvOS(.v17),
        .watchOS(.v10),
    ],
    products: [
        .library(
            name: "TrebuchetPostgreSQL",
            targets: ["TrebuchetPostgreSQL"]
        ),
    ],
    dependencies: [
        .package(path: "../Trebuchet"),
        .package(url: "https://github.com/vapor/postgres-nio.git", from: "1.21.0"),
    ],
    targets: [
        .target(
            name: "TrebuchetPostgreSQL",
            dependencies: [
                .product(name: "Trebuchet", package: "Trebuchet"),
                .product(name: "TrebuchetCloud", package: "Trebuchet"),
                .product(name: "PostgresNIO", package: "postgres-nio"),
            ]
        ),
        .testTarget(
            name: "TrebuchetPostgreSQLTests",
            dependencies: ["TrebuchetPostgreSQL"],
            resources: [
                .copy("setup.sql")
            ]
        ),
    ]
)
