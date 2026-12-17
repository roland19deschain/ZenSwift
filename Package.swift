// swift-tools-version: 6.4

import PackageDescription

let package = Package(
	name: "ZenSwift",
	platforms: [
		.iOS(.v26),
		.tvOS(.v26),
		.macOS(.v26),
		.watchOS(.v26)
	],
	products: [
		.library(
			name: "ZenSwift",
			type: .static,
			targets: ["ZenSwift"]
		)
	],
	dependencies: [],
	targets: [
		.target(
			name: "ZenSwift",
			dependencies: [],
			path: "Sources/"
		),
		.testTarget(
			name: "ZenSwiftTests",
			dependencies: ["ZenSwift"],
			path: "Tests/"
		)
	],
	swiftLanguageModes: [.v6]
)
