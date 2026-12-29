# Mariotutal's Homebrew tap

Source-building formulae for macOS. No Apple Developer account or paid software is required.

## Zone Vibe Mic Guard

```sh
brew tap mariotutal/tap
brew install --build-from-source mariotutal/tap/zone-vibe-mic-guard
micguard install
micguard status
```

Connect the Zone Vibe 100 before `micguard install`. Homebrew compiles the exact versioned source with Apple's free developer tools. The formula verifies the source archive's SHA-256 and does not download the unsigned `.pkg`. It does not activate the login helper during `brew install`.

`micguard install` creates/updates a separate per-user copy for login startup. After `brew upgrade mariotutal/tap/zone-vibe-mic-guard`, run `micguard install` again to update that copy while preserving settings. Use `micguard pause --minutes 30` and `micguard resume` for intentional headset-mic use.

To remove both the background helper and formula:

```sh
micguard uninstall
brew uninstall mariotutal/tap/zone-vibe-mic-guard
```

This custom tap is not a Homebrew/core submission, and source compilation does not make the app Apple-notarized. The project is a preview: older macOS and physical Intel coverage remain limited.

[Source, installer, and all installation instructions](https://github.com/Mariotutal/zone-vibe-mic-guard)

## Maintaining the formula

Generate `Formula/zone-vibe-mic-guard.rb` from the upstream `Homebrew/zone-vibe-mic-guard.rb.in` template using the exact published source asset and its SHA-256. See [the release procedure](https://github.com/Mariotutal/zone-vibe-mic-guard/blob/main/docs/RELEASING.md). Never point the formula to a moving branch or silently change a published source asset.
