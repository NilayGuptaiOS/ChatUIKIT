// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

// Package.swift

import PackageDescription

let package = Package(
    name: "ChatUIKIT",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(
            name: "ChatUIKIT",
            targets: ["ChatUIKIT"]),
    ],
    targets: [
        .target(
            name: "ChatUIKIT"),
        .testTarget(
            name: "ChatUIKITTests",
            dependencies: ["ChatUIKIT"]
        ),
    ]
)
