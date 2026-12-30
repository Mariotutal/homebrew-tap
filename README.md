# Mariotutal's Homebrew tap

Source-building formulae for macOS. No Apple Developer account or paid software is required.

## Stereo Guard

[Stereo Guard](https://github.com/Mariotutal/stereo-guard) keeps Bluetooth headphones in stereo by restoring a preferred microphone when any Bluetooth headset takes over. This formula installs the `micguard` command and helper. The menu bar app comes with the [installer](https://github.com/Mariotutal/stereo-guard/releases).

```sh
brew tap mariotutal/tap
brew install --build-from-source mariotutal/tap/stereo-guard
micguard install
micguard status
```

Homebrew compiles the exact versioned source with Apple's free developer tools. The formula verifies the source archive's SHA-256 and does not download the unsigned `.pkg`. It does not activate the login helper during `brew install`.

`micguard install` creates/updates a separate per-user copy for login startup. After `brew upgrade mariotutal/tap/stereo-guard`, run `micguard install` again to update that copy while preserving settings. Use `micguard pause --minutes 30` and `micguard resume` for intentional headset-mic use.

### If you installed `zone-vibe-mic-guard`

The formula was renamed. Update, upgrade, then update the login helper:

```sh
brew update
brew upgrade mariotutal/tap/stereo-guard
micguard install
```

To remove both the background helper and formula:

```sh
micguard uninstall
brew uninstall mariotutal/tap/stereo-guard
```

This custom tap is not a Homebrew/core submission, and source compilation does not make the app Apple-notarized. The project is a preview: older macOS and physical Intel coverage remain limited.

[Source, installer, and all installation instructions](https://github.com/Mariotutal/stereo-guard)

## Maintaining the formula

The formula is `Formula/stereo-guard.rb`. For each release, generate it from the upstream `Homebrew/stereo-guard.rb.in` template using the exact published source asset and its SHA-256. `formula_renames.json` moves people from the old `zone-vibe-mic-guard` name. See [the release procedure](https://github.com/Mariotutal/stereo-guard/blob/main/docs/RELEASING.md). Never point the formula to a moving branch or silently change a published source asset.
