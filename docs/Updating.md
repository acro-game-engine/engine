# Updating the editor

An editor installed from a [release](https://github.com/thenatespack/Acro/releases) can update itself
to the latest published release. The code is in `Sources/EditorCore/EngineUpdater.swift` (the mechanics)
and `Sources/EditorCore/EditorUpdater.swift` (commands, the session's job and `Editor --update`).

## Using it

- **Automatically:** once a day at startup, the editor checks for a newer release. If it finds one, it
  offers it: **Install**, **Skip This Version** (that version isn't offered again, but later ones are),
  or **Not Now**. You can turn this off in Settings ▸ Startup ▸ *Check for engine updates* (the editor
  setting `checkForUpdates`). `ACRO_UPDATE_CHECK=0` turns it off for one run.
- **Install** downloads this platform's archive, checks it against the release's `SHA256SUMS.txt` and
  unpacks it next to the install. Then **Restart Now** restarts into the new version, or **Later**
  installs it when you next quit. Projects aren't touched. As with any quit, unsaved scene changes are
  kept for recovery.
- **Commands** (the editor UI, MCP clients and tests run the same ones):
  - `update.check`: reports the latest release and whether this editor can install it. Read-only.
  - `update.install {confirm: true}`: downloads, verifies and stages the update.
  - `update.restart {confirm: true}`: quits and starts the new version.
- **Command line:**
  - `Editor --update --check` prints whether an update exists. It exits with 0 when up to date and 10
    when a newer release exists.
  - `Editor --update` installs it as soon as the command exits. Quit any open editor from the same
    install first.

## What can update

Only an editor installed from a release archive. The packaging scripts (`Scripts/package-release.sh`
and `.ps1`) write `acro-install.json` into it, naming the archive it came from:

| Install | Marker | Update |
|---|---|---|
| macOS `Editor.app` (from the zip) | `Editor.app/Contents/Resources/acro-install.json` | Replaces `Editor.app` |
| Linux folder (from the tar.gz) | Next to `Editor` | Replaces the folder |
| Windows folder (from the zip) | Next to `Editor.exe` | Replaces the folder |
| Windows MSI (Program Files) | Next to `Editor.exe`, `"format": "msi"` | Runs the new MSI (asks for administrator rights) |

The folder keeps its name. A Linux or Windows folder you unpacked as `Acro-0.79.5-linux-x86_64` still
has that name after updating to a later version.

An editor built from a checkout (`swift run Editor`, `Scripts/make-editor-app.sh`) has no marker. It
can run `update.check`, but it's told to `git pull` and rebuild, and it never checks by itself.

An editor whose folder isn't writable (except an MSI install) is told to move it or download the
release by hand.

Releases before the first one with the marker (0.79.5 and earlier) can't update themselves: install
the next release by hand once.

## How it works

1. **Check.** `GET https://api.github.com/repos/thenatespack/Acro/releases/latest` returns the latest
   published release (GitHub never returns drafts or prereleases there). `ACRO_UPDATE_REPO=<owner>/<name>`
   points the check at a fork, and `ACRO_UPDATE_API=<url>` at another API root (a test server). It is
   newer when its tag's MAJOR.MINOR.PATCH is greater than `EngineVersion.current`.
2. **Download.** The editor fetches the asset `Acro-<version>-<package>.<format>` named by the marker,
   plus `SHA256SUMS.txt`. Downloads are HTTPS only, redirects included: GitHub redirects release
   downloads to its file host. The engine's own HTTP client (`AcroHTTP`) does the work: URLSession on
   macOS, sockets plus the system's OpenSSL on Linux and Windows.
3. **Verify.** The archive's SHA-256 (`NetDigest`) must match `SHA256SUMS.txt`. If the release has no
   `SHA256SUMS.txt`, or it doesn't list the file, the update is refused.
4. **Stage.** The editor unpacks the archive into `.acro-update-<version>/` beside the install, on the same
   volume, so the swap is a rename: `ditto` on macOS, `tar` on Linux and Windows. An MSI goes to a
   temporary folder instead. It then checks that the new copy has the executable and a marker for the
   same platform.
5. **Swap.** A helper script starts at once and waits for the editor's process to exit:
   `.acro-update-<version>-install.sh`, or `-install.ps1` on Windows. Then it:
   - moves the old install aside;
   - moves the new one in;
   - deletes the old one, or moves it back if the move failed;
   - starts the new editor if `update.restart` asked for that.

   It logs to `acro-update.log` beside the install, and to the temporary folder for an MSI.

## Releasing

Nothing to do beyond the usual `Scripts/release-local.sh`. The archives carry the marker, and the
Release workflow publishes `SHA256SUMS.txt`. An update is offered only once the release is published
(not while it's a draft), so editors never see a release whose Windows files are still building.
