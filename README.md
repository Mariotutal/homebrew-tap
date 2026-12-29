# Mariotutal's Homebrew tap

Source-building formulae for macOS. No Apple Developer account or paid software is required.

## Stereo Guard

The project is now [Stereo Guard](https://github.com/Mariotutal/stereo-guard). It keeps Bluetooth headphones in stereo by restoring a preferred microphone when any Bluetooth headset takes over.

The published Homebrew formula is still the earlier **Zone Vibe Mic Guard 0.3.0** release. That formula remains available under the old name until Stereo Guard 0.4.0 is published:

```sh
brew tap mariotutal/tap
brew install --build-from-source mariotutal/tap/zone-vibe-mic-guard
micguard install
micguard status
```

Homebrew compiles the exact versioned source with Apple's free developer tools. The formula verifies the source archive's SHA-256 and does not download the unsigned `.pkg`. It does not activate the login helper during `brew install`.

`micguard install` creates/updates a separate per-user copy for login startup. After `brew upgrade mariotutal/tap/zone-vibe-mic-guard`, run `micguard install` again to update that copy while preserving settings. Use `micguard pause --minutes 30` and `micguard resume` for intentional headset-mic use.

To remove both the background helper and formula:

```sh
micguard uninstall
brew uninstall mariotutal/tap/zone-vibe-mic-guard
```

This custom tap is not a Homebrew/core submission, and source compilation does not make the app Apple-notarized. The project is a preview: older macOS and physical Intel coverage remain limited.

[Source, installer, and all installation instructions](https://github.com/Mariotutal/stereo-guard)

## Maintaining the formula

The current published formula is `Formula/zone-vibe-mic-guard.rb` for v0.3.0. After Stereo Guard 0.4.0 is released, generate `Formula/stereo-guard.rb` from the upstream `Homebrew/stereo-guard.rb.in` template using the exact published source asset and its SHA-256. See [the release procedure](https://github.com/Mariotutal/stereo-guard/blob/main/docs/RELEASING.md). Never point the formula to a moving branch or silently change a published source asset.
