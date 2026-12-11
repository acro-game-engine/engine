# Contributing to Acro

Thanks for your interest in improving Acro. This repository is the engine ([acro-game-engine/engine](https://github.com/acro-game-engine/engine)); the editor and the samples have their own repositories, [acro-game-engine/editor](https://github.com/acro-game-engine/editor) and [acro-game-engine/samples](https://github.com/acro-game-engine/samples), with their own issues and pull requests. This guide covers how to set up a working copy, the checks a change needs to pass, and how to send it.

## Before you start

- **Bugs:** open an issue using the bug report template. Include your platform, graphics backend (Metal or Vulkan), and steps to reproduce.
- **Features and larger changes:** open an issue first to discuss the design. That avoids work on something that doesn't fit the engine's direction.
- **Security problems:** don't open a public issue; follow [SECURITY.md](SECURITY.md).

## Set up

You need Swift 6.4 (Xcode 27 on macOS). See [Building](README.md#building) for each platform's dependencies, then:

```sh
git clone <your fork>
cd engine
Scripts/version.sh install   # once per clone: version-bump pre-commit hook and merge driver
swift build
```

To try an engine change in the editor or the demos, clone the editor and samples beside this repository: in local development they depend on it by path (`../engine`). Use release builds (`-c release`) when you run the demo or editor, or measure performance. Debug builds are much slower per frame.

## Making a change

### Code

- Follow the style of the surrounding code: the same naming, comment style, and file organization.
- Keep game-facing rendering code backend-neutral: use `RenderDevice`, `RenderPass`, and `ComputePass` rather than Metal or Vulkan directly.
- Guard platform-specific code with `#if os(...)` or `#if canImport(...)`. The engine ships on macOS, Linux, and Windows, so a POSIX-only call such as `getuid()` breaks the Windows build (the one platform CI checks).
- Avoid local variables that shadow a method of the same name (for example `let close = Button(...) { close() }`). Some compiler versions resolve the call to the variable. Call `self.close()` and name the variable `closeButton`.

### Tests

Tests use Swift Testing and live in `Tests/EngineTests`, `Tests/EngineMCPTests`, and (macOS and Linux) `Tests/EngineDBTests`, `Tests/AcroAuthTests` and `Tests/AcroBotTests`. Test data, including a copy of the sample project's files some tests play (`Tests/EngineTests/Resources/SampleProject`), is in `Tests/EngineTests/Resources`.

- Add or update tests for the behavior you change.
- Run the suites your change touches with `swift test --filter <SuiteName>`, and the full `swift test` before you open a pull request.
- Tests that wait on background work (asset loading, job systems) should wait for a condition with a timeout, not a fixed number of frames. CI runners are slower than development machines.
- There's no CI yet. Run the tests locally: `swift test` on a Mac, and `Scripts/linux-docker-ci.sh` (Docker Desktop; debug and release builds, and `swift test` under lavapipe Vulkan) for Linux. Run both before pushing to `main` or opening a pull request.
- `Scripts/test-suites-alone.sh` runs every suite on its own. Use it when a suite passes in the full run but might depend on state another suite sets up.

### Generated files

Some committed files are generated. Regenerate them when you change their source; their tests fail if they're out of date.

| When you change | Run |
|---|---|
| GLSL shaders (`*.vert`, `*.frag`, `*.comp`) | `Scripts/compile-shaders.sh` (needs `glslc` and SPIRV-Cross) |

### Documentation

Public API in `Engine` is documented with `///` comments, which become the [API reference](https://acro-game-engine.github.io/engine/documentation/engine/). Its landing page and articles live in `Sources/Engine/Engine.docc`. Document new public symbols, and check the result locally:

```sh
Scripts/build-docs.sh            # writes the site to .build/docs
Scripts/build-docs.sh --preview  # serves it at http://localhost:8080/documentation/engine
```

The Docs workflow builds the reference for every pull request and publishes it from `main`.

### Rendering changes

Render the demo scenes on every available backend and check that they match, with [samples](https://github.com/acro-game-engine/samples) checked out beside this repository (it uses the engine at `../engine`):

```sh
cd ../samples && Scripts/render-scenes.sh
```

CI doesn't render scenes, so this local check is the only one for rendering changes.

### Versions and the changelog

The pre-commit hook installed by `Scripts/version.sh install` bumps the engine version automatically: MINOR when the public API of `Engine` (any of its modules, `Sources/Engine*`) or `EngineMCP` changes, PATCH for other source changes. Don't edit `Sources/EngineCore/Core/EngineVersion.swift` or `.engine-version` by hand. A MAJOR bump is a maintainer decision (`Scripts/version.sh major`).

Add a line describing user-visible changes under **Unreleased** in [CHANGELOG.md](CHANGELOG.md).

### Releases

Maintainers publish releases from a tag. The engine is released as source (a Swift package that depends on version tags), so there are no archives; the editor's are built and released by [acro-game-engine/editor](https://github.com/acro-game-engine/editor).

1. Rename **Unreleased** in the changelog to `## [X.Y.Z] - YYYY-MM-DD`, where `X.Y.Z` is the output of `Scripts/version.sh`. Add a fresh **Unreleased** section above it. The release notes come from this section.
2. Commit, then check `Scripts/version.sh` again (the pre-commit hook can bump the version; fix the changelog heading if it did).
3. Run `Scripts/release-local.sh`. It checks the tree and the changelog, tags `vX.Y.Z`, and pushes `main` and the tag (`--check` runs only the checks).
4. Publish a GitHub Release for the tag, with the changelog section as its notes (`gh release create vX.Y.Z --notes-file <notes>`).

## Pull requests

1. Fork the repository and create a branch from `main`.
2. Make your change, with tests and regenerated files.
3. Run `swift test` and fix any failures.
4. Open a pull request and fill in the template. Keep each pull request to one change; separate refactors from behavior changes.

CI runs the Windows build and checks for every pull request; run the macOS and Linux tests locally (see [Tests](#tests)) and say so in the pull request. A maintainer will review once CI passes.

## License

Acro is licensed under the [Mozilla Public License 2.0](LICENSE). By contributing, you agree that your contributions are licensed under the same terms.
