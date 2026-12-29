# SwiftPython

**Python libraries, native Swift apps.**

Call Python from Swift, keep models loaded in worker processes, stream results,
and connect numerical workloads to native audio and Metal.
SwiftPython includes Python 3.13, so your users do not need to install Python.

[Get started](docs/api-guide/) · [Examples](Examples/) ·
Product page: [SwiftPython](https://swiftpython.dev/) ·
[Download 0.8.2](https://github.com/mikhutchinson/swiftpython-commercial/releases/tag/v0.8.2)

## Make your first call

Add the package in Xcode with **Exact Version** `0.8.2`, or use SwiftPM:

```swift
.package(
    url: "https://github.com/mikhutchinson/swiftpython-commercial.git",
    exact: "0.8.2"
)
```

Add `SwiftPythonRuntime` to your app target:

```swift
.product(name: "SwiftPythonRuntime", package: "swiftpython-commercial")
```

Then call Python from an asynchronous function or task:

```swift
import SwiftPythonRuntime

let result: Double = try await Python.run {
    let math = try Python.import("math")
    return try Double(pythonObject: try math.sqrt(144.0))
}
print(result) // 12.0
```

Use `Python.run` for short calls in your app process. For heavier work, a
`PythonProcessPool` runs independent Python interpreters in worker processes:

```swift
try await withProcessPool(workers: 2) { pool in
    let result: Double = try await pool.invokeResult(
        module: "math",
        function: "sqrt",
        args: [.python(144.0)]
    )
    print(result)
}
```

The scoped helper waits for worker shutdown when the work finishes or throws.
For this sidecar example, embed the matching `SwiftPythonWorker` from the complete
distribution in your app's `Contents/MacOS` directory.

## Build something

- **[Particle Showcase](Examples/ParticleShowcase/):** NumPy moves 1,048,576
  particles while Swift and Metal render their shared positions. Try the live
  controls or export a video.
- **[Iris](Examples/IrisDemo/):** explore datasets, train scikit-learn classifiers,
  inspect held-out mistakes, and change measurements to get new predictions.

```sh
git clone https://github.com/mikhutchinson/swiftpython-commercial.git
cd swiftpython-commercial
Examples/IrisDemo/scripts/build_app.sh --open
```

The example builders download their dependencies and create development apps
that run offline. [See both examples and their prerequisites.](Examples/)

## What’s new in 0.8.2

SwiftPython 0.8.2 for macOS improves worker startup and recovery.

- Startup, health checks and callback registration now wait asynchronously for worker replies.
- A failed extension launch can release its reservation when the operating system reports that the exact launch exited. A timeout or an XPC disconnection alone cannot free a worker identity.
- Capacity errors report the reserved and configured worker counts. Process pool diagnostics distinguish an interrupted launch from a confirmed exit of a running worker.
- Scoped Metal operations preserve the caller’s task and cancellation across mixed Debug and optimized builds. Existing mapped buffers and worker protocol v6 remain supported.

## What’s new in 0.8.1

Python workers can now dispatch exactly the threads their Metal kernels need. With trusted source, a grid of 2,048 threads can use a buffer of 208,364 elements without running extra threads. Each ordinary binding needs at least one scalar per thread. For a smaller lookup table or a fixed output, declare the exact shape, for example `metal.read("float32", shape=(2,))`. Keep shader indexing within that shape.

Binding errors include the kernel, binding, shape, grid and reason where known. Inspect `metal.capabilities()`, `kernel.capabilities()` and `metal.memory()` for device limits and worker memory. After `job.wait()`, call `job.stats()` for GPU duration and submission-to-start latency where available. A retained host scope records the last memory sample and observed worker failures.

Mapped buffers still support zero-copy access through `metal.empty` and `buffer.view()`. Release views before dispatch. Existing catalog bindings retain their exact shape checks. Update the Swift package and embedded worker together and rebuild your client.

## What’s new in 0.8.0

SwiftPythonMetalInterop now lets a Python worker run Metal compute through its host. The app selects the device and grants a catalog of kernels or explicitly allows trusted source compilation for one result call. Existing calls keep their permissions.

For cooperating workers, use `transfer: .mapped(capacity: 20 << 20)` on the host's `makeScope` call. Python can write directly into `metal.empty` buffers through `buffer.view(writable=True)`. Release the view and all slices before dispatch. Read completed results with `buffer.view()`. Mapped mode requires shared storage. The default still copies, and conversions to Python bytes or lists can copy.

Update the Swift package, embedded worker and any guest helpers together. Rebuild your client after changing the pin.

## What’s new in 0.7.2

SwiftPM 6.4 command-line apps can now load the bundled Python and SwiftPythonEngine frameworks with a standard `swift build`. The package supplies the dependency information Swift Build needs to find the frameworks beside your executable. No custom linker flags or environment variables are required. The four product names stay the same.

Worker pools also have two new APIs.

- Catch `ProcessPoolCapacityError` to distinguish a shortage of extension identities from a startup failure. Inspect the requested worker count, current reservations and cleanup status.
- Pass a fresh `ProcessPoolDiagnostics` to the pool initializer for a bounded trace of acquisition, launch, replacement and command failures. The trace preserves construction and cleanup failures without retaining command text, paths or environment values.

An unused reservation becomes available immediately when SwiftPython can prove that no launch was requested. A lost reply after dispatch still has an unknown outcome. Worker recovery never replays a submitted command.

Update your exact pin to `0.7.2`. If you ship a sidecar, replace it with the matching `SwiftPythonWorker` from the complete SDK archive and rebuild your app.

## What’s new in 0.7.1

SwiftPython now throws a conversion error if distinct Python dictionary keys would become equal in Swift. For example, converting `{'1': 10, 1: 20}` to `[String: Int]` reports the collision in both direct and process-pool execution. This also protects canonically equivalent Unicode keys and integers that round to the same floating-point value.

- Typed dictionary and set conversions check for collisions in both directions.
- Process pools preserve healthy workers after local conversion errors and reject invalid callback arguments and malformed responses.
- Resource monitoring honors faster sampling intervals. Accelerator checks use current allocation reports, and retiring a worker clears stale usage.
- The public Swift signatures and wire versions are unchanged from 0.7.0.

## What’s new in 0.7.0

The first stable SwiftPython release preserves the public interfaces and existing wire versions of Preview 1.7 while updating the bundled interpreter and certificate trust.

- Python 3.13.17 with explicit security backports for CVE-2026-114583 and CVE-2026-115557.
- VM image provisioning builds a patched Python 3.12.15 with the same protections and current trust/bootstrap inputs, preserving the Linux package ABI.
- Native shared-ring streaming publishes headers atomically and preserves concurrent abort flags. It requires a matching worker that declares `stream.atomic-ring.v1`; older workers are refused safely for this operation.
- Tar extraction rejects links that replace the extraction destination.
- TLS verification rejects the eight compromised eMudhra intermediate public keys, including when an older CA bundle is supplied.
- The October 20, 2026 Mozilla CA bundle and ensurepip with pip 26.2.2 / certifi 2026.10.19.

Applications must adopt this SDK release and refresh their own package environments. Existing installed applications and virtual environments are not updated by installing the SDK.

## What’s new in Preview 1.7

Resource pressure no longer rejects work or blocks worker startup, growth,
reactivation or replacement. Idle reclamation preserves a healthy endpoint,
queued requests wait through replacement, and side-channel progress remains
available while compute capacity is occupied. Caller limits, cancellation,
shutdown and physical transport/allocation failures retain their authority.

Semantic duplex controls pace through their existing replies so concurrent
bursts preserve every request within the worker’s bounded management queues.
Linux source compilation also uses the portable trust-digest fallback.
Public Swift APIs and wire protocols are unchanged.

## What’s new in Preview 1.6

Preview 1.6 fixes a stall when many concurrent operations create a retained
Python object, call a method and release it. Worker memory-limit application
now fails before a pool becomes usable if the operating system refuses the
requested limit, and successful limits are reapplied during worker replacement.
Public Swift APIs and worker wire versions are unchanged.

`WorkerResourceLimits.maxMemoryBytes` is an absolute virtual address-space limit, including
existing mappings. It is not an RSS budget. On macOS, a small value such as
512 MiB may be below the interpreter’s existing virtual mappings and will be
rejected with an actionable resource error. Choose a limit that the worker can
install; removing the limit is not required for replacement.

## What's new in Preview 1.3

Preview 1.3 updates the bundled interpreter to Python 3.13.16. Python child
processes, including `multiprocessing` workers, now run the bundled
interpreter. In a sandboxed Mac app, `multiprocessing`,
`concurrent.futures.ProcessPoolExecutor`, `shared_memory`, and managed tensors
work when the app is signed with an application group of at most 17 bytes,
such as `TEAMID.ipc`. If the app declares several groups, name the short one
with the `SwiftPythonIPCApplicationGroup` key in its Info.plist. Without a
usable group, Python's IPC calls fail with an error naming the missing
entitlement, and managed tensors are refused. Public APIs are unchanged.

Preview 1.3 also preserves `CancellationError` when an admitted duplex message
writer is cancelled while waiting for credit. Partial write progress is retained
so the session can continue.

## Preview 1.2

Preview 1.2 fixes cross-process worker ownership and shared worker-ledger
persistence. Another live process's workers remain protected, while confirmed
orphan cleanup remains available. Public APIs are unchanged.

## Preview 1.1

Preview 1.1 fixes concurrent duplex writes, session completion and cleanup,
and stale responses after worker replacement. Public APIs are unchanged. [Mac and iPad duplex benchmarks](https://swiftpython.dev/benchmarks/duplex/).

Current release: `0.8.2`. [Distribution verification](docs/distribution-verification.md).

## Preview 1

Preview 1 adds app-owned XPC and ExtensionFoundation workers through
`SwiftPythonWorkerService` and the [consumer assembly kit](Consumer/).
It includes explicit worker context configuration, recoverable logical sessions,
and improvements to callback ownership, worker shutdown and VM restore behavior.

This release supplies macOS binaries for Apple Silicon and Intel. macOS 15 or
later is required; ExtensionFoundation hosting requires macOS 26. The iOS demo
on the website shows four native Python workers computing a Julia fractal in
an iPad app.

## Choose your products

| Product | Use it for |
|---|---|
| `SwiftPythonRuntime` | Python calls, process pools, retained objects, callbacks, streaming, task graphs and duplex sessions |
| `SwiftPythonWorkerService` | Workers hosted in your app's XPC services or extensions |
| `SwiftPythonAudioInterop` | Native audio capture and playback with duplex sessions |
| `SwiftPythonMetalInterop` | Metal buffer integration and GPU ownership |

The package includes the Python runtime and Engine dependencies automatically.
Import the public products your app uses. Bundle additional Python packages,
such as NumPy, for the supplied Python 3.13 runtime and your target architecture.

## Package your app

Download the **complete distribution** for the matched worker, audio probe,
consumer kit, VM helpers, examples and entitlement templates. SwiftPM downloads
the six XCFramework assets used by the four products.

For a sidecar app, the basic layout is:

```text
YourApp.app/
  Contents/
    Frameworks/
      SwiftPythonEngine.framework/
      Python.framework/
    MacOS/
      YourApp
      SwiftPythonWorker
```

Embed Engine once and sign nested code before signing the outer app. Xcode links
and embeds Python through the package dependency; no host interpreter,
`PYTHONHOME` or custom Python linker paths are needed.

For XPC services or extensions, follow the [consumer kit](Consumer/README.md).
For audio readiness checks, embed the matching `SwiftPythonAudioProbe` at
`Contents/MacOS/SwiftPythonAudioProbe`, configure microphone permission on the
parent app, and follow [the audio guide](docs/api-guide/ch11-apple-interop.md).

Keep binaries and helpers on the same release. Use the supplied
[entitlement templates](Entitlements/) for your app's sandbox policy, then sign
and notarize your finished application for distribution.

[Packaging guide](https://swiftpython.dev/docs/packaging/) ·
[Documentation](https://swiftpython.dev/docs/) ·
[All releases](https://github.com/mikhutchinson/swiftpython-commercial/releases)

## License

See [LICENSE](LICENSE) for the terms and [LICENSING.md](LICENSING.md) for common questions.
