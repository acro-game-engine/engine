// swift-tools-version: 6.0
// The Windows module maps of the system libraries (Vulkan, GLFW, zlib), as a package for the
// per-module engine packages in Sources/Engine*/Package.swift and the root package's targets on
// Windows (see the root Package.swift, "Engine DLLs on Windows"). Header and library folders
// come from VULKAN_SDK, GLFW_DIR and ZLIB_DIR (see Package.swift).
import PackageDescription

let package = Package(
    name: "AcroWindowsLibraries",
    platforms: [.macOS(.v14)],
    products: ["CVulkan", "CGLFW", "CZlib"].map { .library(name: $0, targets: [$0]) },
    targets: [
        .systemLibrary(name: "CVulkan", path: "CVulkan"),
        .systemLibrary(name: "CGLFW", path: "CGLFW"),
        .systemLibrary(name: "CZlib", path: "CZlib"),
    ]
)
