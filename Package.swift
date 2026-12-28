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
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.1/SwiftPythonWorkerService.xcframework.zip",
            checksum: "dfa66270dd6d92dd07833a39fe95f8c5e363cd807bcda75a5334ec5ca357cc01"
        ),
        .binaryTarget(
            name: "SwiftPythonRuntime",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.1/SwiftPythonRuntime.xcframework.zip",
            checksum: "c0a1ba93e340f48926a5e2ae27b2e75e5642e5ed97881b24445491a32cb98982"
        ),
        // Link/embed dependency only. Deliberately absent from products.
        .binaryTarget(
            name: "SwiftPythonEngine",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.1/SwiftPythonEngine.xcframework.zip",
            checksum: "281d2c4fbabfad728f4841f6cef8b7df7428aabdd901366a31d762595e4330cc"
        ),
        // Private CPython runtime. Inclusion in each product makes Xcode embed
        // and sign it automatically; consumers install no system Python.
        .binaryTarget(
            name: "Python",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.1/Python.xcframework.zip",
            checksum: "e93c5a534f717fcd7b5b5582631bc1e8f9aea1a3c482f104aa4245a995d925fd"
        ),
        .binaryTarget(
            name: "SwiftPythonAudioInterop",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.1/SwiftPythonAudioInterop.xcframework.zip",
            checksum: "cf2b5861d9734255dff4b3e31deef2f5061ff8d936c7ac306f197f5743611e0a"
        ),
        .binaryTarget(
            name: "SwiftPythonMetalInterop",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.1/SwiftPythonMetalInterop.xcframework.zip",
            checksum: "946c2a0260e20a5c5636d5612d97c29627b7f5a6da3dab642292662334c9b637"
        ),
    ]
)
