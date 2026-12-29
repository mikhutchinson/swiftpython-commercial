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
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.2/SwiftPythonWorkerService.xcframework.zip",
            checksum: "f1278b75eba13a6ca93dd200fa12f63800370a0042bf7d94dfb47a1f7868ecb4"
        ),
        .binaryTarget(
            name: "SwiftPythonRuntime",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.2/SwiftPythonRuntime.xcframework.zip",
            checksum: "5ebc3c69271f63bad89d62b705d3eede36b2cfea1e5c6086004c12ee72f409ed"
        ),
        // Link/embed dependency only. Deliberately absent from products.
        .binaryTarget(
            name: "SwiftPythonEngine",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.2/SwiftPythonEngine.xcframework.zip",
            checksum: "ebba4e126eb57a6044996a4a7ca2a4f6bebcda6629eb4fe3af75188c85ad5ad8"
        ),
        // Private CPython runtime. Inclusion in each product makes Xcode embed
        // and sign it automatically; consumers install no system Python.
        .binaryTarget(
            name: "Python",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.2/Python.xcframework.zip",
            checksum: "89cc7176989cb42ce9f27fa1ee7664af1bf620992b658b6a68c710ce645a354d"
        ),
        .binaryTarget(
            name: "SwiftPythonAudioInterop",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.2/SwiftPythonAudioInterop.xcframework.zip",
            checksum: "57606d22f543316263ec4a82dcc2a1ea81f12266cfbdef9bb5cdd902d6450c05"
        ),
        .binaryTarget(
            name: "SwiftPythonMetalInterop",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.8.2/SwiftPythonMetalInterop.xcframework.zip",
            checksum: "cea7c7a78b20949a144c2fd7e6ff871d59b58c4a841b5ed1d83871463cf99e1a"
        ),
    ]
)
