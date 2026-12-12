import EngineAssets

/// Registers this module's importers in `AssetImporterRegistry.builtIn`. Declared (without a
/// body) in EngineAssets/Assets/AssetImporter.swift, which can't import this module; the linker
/// resolves that declaration to this function by its symbol name.
@_silgen_name("acro_engineMeshBuild_registerImporters")
package func registerMeshBuildImporters(_ registry: inout AssetImporterRegistry) {
    registry.register(ProceduralTextureImporter())
    registry.register(MeshBuildImporter())
    registry.register(TerrainImporter())
    registry.register(GridMapImporter())
    registry.register(PathBuildImporter())
    registry.register(CharacterImporter())
    registry.register(GroomImporter())
    registry.register(ClothImporter())
}

#if ENGINE_DLLS
/// The same for ENGINE_DLLS builds (Windows: each engine module is a DLL of its own), where
/// EngineAssets looks this up at run time (`MeshBuildRegistration` there).
@_cdecl("acro_engineMeshBuild_registerImporters_c")
package func registerMeshBuildImportersFromC(_ registry: UnsafeMutableRawPointer) {
    registerMeshBuildImporters(&registry.assumingMemoryBound(to: AssetImporterRegistry.self).pointee)
}
#endif
