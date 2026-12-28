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
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.0/SwiftPythonWorkerService.xcframework.zip",
            checksum: "3ab0dc3031f2c9631ee8fd9a78cabdc2dd975e6677dee4390ea1c426be407dc7"
        ),
        .binaryTarget(
            name: "SwiftPythonRuntime",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.0/SwiftPythonRuntime.xcframework.zip",
            checksum: "6c18b143eacdb5402e87fc95afc89ddc683225533c1527297d6d59fcee1ba542"
        ),
        // Link/embed dependency only. Deliberately absent from products.
        .binaryTarget(
            name: "SwiftPythonEngine",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.0/SwiftPythonEngine.xcframework.zip",
            checksum: "e2a04eef4a6de2d76e0636b4533de0a1ae37163cc9b4e0cfbef33426607123ab"
        ),
        // Private CPython runtime. Inclusion in each product makes Xcode embed
        // and sign it automatically; consumers install no system Python.
        .binaryTarget(
            name: "Python",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.0/Python.xcframework.zip",
            checksum: "31e11ba5650cc98af0e5d490ff796c8103c6fede123cca03b315cff97359e927"
        ),
        .binaryTarget(
            name: "SwiftPythonAudioInterop",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.0/SwiftPythonAudioInterop.xcframework.zip",
            checksum: "64a187204ca57e31ff893e0ca66174d7ff7c8b68481cc2690fa9dedc9a0c8e3b"
        ),
        .binaryTarget(
            name: "SwiftPythonMetalInterop",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.0/SwiftPythonMetalInterop.xcframework.zip",
            checksum: "13ae0c3d85d4975ff1f2d3321fd5bb8918ba4ef80386c6f683e546d8de9f3ecc"
        ),
    ]
)
