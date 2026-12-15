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
                "SwiftPythonWorkerService", "SwiftPythonRuntime", "SwiftPythonEngine", "Python"
            ]
        ),
        .library(
            name: "SwiftPythonRuntime",
            targets: ["SwiftPythonRuntime", "SwiftPythonEngine", "Python"]
        ),
        .library(
            name: "SwiftPythonAudioInterop",
            targets: [
                "SwiftPythonAudioInterop", "SwiftPythonRuntime", "SwiftPythonEngine", "Python"
            ]
        ),
        .library(
            name: "SwiftPythonMetalInterop",
            targets: [
                "SwiftPythonMetalInterop", "SwiftPythonRuntime", "SwiftPythonEngine", "Python"
            ]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "SwiftPythonWorkerService",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.7.1/SwiftPythonWorkerService.xcframework.zip",
            checksum: "addd81b3b2e903ae86bcd2def645d36755de17e9a9a5b312a2f13e9c8fcd14d5"
        ),
        .binaryTarget(
            name: "SwiftPythonRuntime",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.7.1/SwiftPythonRuntime.xcframework.zip",
            checksum: "2d97525ead5692bc3c42c091aa302f1a159af1845080848bb7f152b6bdcbccb9"
        ),
        // Link/embed dependency only. Deliberately absent from products.
        .binaryTarget(
            name: "SwiftPythonEngine",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.7.1/SwiftPythonEngine.xcframework.zip",
            checksum: "53ba2d2ab838eefa9860b822697d16df95eb84b6997850b1c358ad9550d4c8ee"
        ),
        // Private CPython runtime. Inclusion in each product makes Xcode embed
        // and sign it automatically; consumers install no system Python.
        .binaryTarget(
            name: "Python",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.7.1/Python.xcframework.zip",
            checksum: "fbc2c2d04a8c64d97641220ea9d60be152f08f28eb4ab8351d0d41beb7a2424f"
        ),
        .binaryTarget(
            name: "SwiftPythonAudioInterop",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.7.1/SwiftPythonAudioInterop.xcframework.zip",
            checksum: "71d9579510cdd9593e38112aca490ee0b86afcbfa188c75a3fc2cc36b1b7c809"
        ),
        .binaryTarget(
            name: "SwiftPythonMetalInterop",
            url: "https://github.com/mikhutchinson/swiftpython-commercial/releases/download/v0.7.1/SwiftPythonMetalInterop.xcframework.zip",
            checksum: "4f8147e5c93d4b396d874bb010bba0725ed38c3bee42099a4e154ca5cfe90d23"
        ),
    ]
)
