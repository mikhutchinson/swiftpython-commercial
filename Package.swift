// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "swiftpython-commercial-binaries",
    platforms: [
        .macOS(.v15)
    ],
    products: [
        .library(
            name: "SwiftPythonWorkerService",
            targets: [
                "SwiftPythonWorkerService", "SwiftPythonRuntime", "SwiftPythonEngine", "Python", "SwiftPythonRuntimeLink"
            ]
        ),
        .library(
            name: "SwiftPythonRuntime",
            targets: ["SwiftPythonRuntime", "SwiftPythonEngine", "Python", "SwiftPythonRuntimeLink"]
        ),
        .library(
            name: "SwiftPythonAudioInterop",
            targets: [
                "SwiftPythonAudioInterop", "SwiftPythonRuntime", "SwiftPythonEngine", "Python", "SwiftPythonRuntimeLink"
            ]
        ),
        .library(
            name: "SwiftPythonMetalInterop",
            targets: [
                "SwiftPythonMetalInterop", "SwiftPythonRuntime", "SwiftPythonEngine", "Python", "SwiftPythonRuntimeLink"
            ]
        ),
    ],
    targets: [
        // SwiftPM 6.4 otherwise omits @loader_path in command-line consumers
        // whose dependencies are all binary targets.
        .target(
            name: "SwiftPythonRuntimeLink",
            dependencies: ["SwiftPythonRuntime", "SwiftPythonEngine", "Python"]
        ),
        .binaryTarget(
            name: "SwiftPythonWorkerService",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.7.2/SwiftPythonWorkerService.xcframework.zip",
            checksum: "1436932a642d87f21fe93f10c0a4ab60e1d1a8e3d98a6805947c0a7dd0df519a"
        ),
        .binaryTarget(
            name: "SwiftPythonRuntime",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.7.2/SwiftPythonRuntime.xcframework.zip",
            checksum: "a78cd2b8488a6cb929b784fc970c414397ae26b5d712c84376e368c73ecb8c72"
        ),
        // Link/embed dependency only. Deliberately absent from products.
        .binaryTarget(
            name: "SwiftPythonEngine",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.7.2/SwiftPythonEngine.xcframework.zip",
            checksum: "7cabfd33da9abb887c4895c44710eae908d0a943ebe76f40844c82e02c076840"
        ),
        // Private CPython runtime. Inclusion in each product makes Xcode embed
        // and sign it automatically; consumers install no system Python.
        .binaryTarget(
            name: "Python",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.7.2/Python.xcframework.zip",
            checksum: "87edf0f8938eed5ed1071135e6a7092ab6d3e13beaa4b873d4c3dc39be50ea2e"
        ),
        .binaryTarget(
            name: "SwiftPythonAudioInterop",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.7.2/SwiftPythonAudioInterop.xcframework.zip",
            checksum: "7aaaa2c65c419843b10247db89178a9221c95ea67cfd3cda1e050e9f3fc913d9"
        ),
        .binaryTarget(
            name: "SwiftPythonMetalInterop",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.7.2/SwiftPythonMetalInterop.xcframework.zip",
            checksum: "b40f825b221cede68fd084ce66ec4066bd9eea169c0b122ef9a7697904310c28"
        ),
    ]
)
