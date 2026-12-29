class ZoneVibeMicGuard < Formula
  desc "Restore your preferred microphone when a Bluetooth headset takes over"
  homepage "https://github.com/Mariotutal/zone-vibe-mic-guard"
  url "https://github.com/Mariotutal/zone-vibe-mic-guard/releases/download/v0.3.0/zone-vibe-mic-guard-0.3.0.tar.gz"
  version "0.3.0"
  sha256 "3d631546d53092672319cc235d31e45cdfd8141c83680ff54d76567da64b37a6"
  license "MIT"

  depends_on :macos
  uses_from_macos "swift" => :build

  on_macos do
    depends_on macos: :ventura
  end

  def install
    system "/bin/sh", "build.sh"
    bin.install ".build/native/micguard"
  end

  def caveats
    <<~EOS
      This formula builds locally from the versioned, checksum-pinned source.
      It does not download the unsigned package or start a microphone service.

      Connect your Zone Vibe 100, then enable the per-user helper:
        micguard install
        micguard status

      After a Homebrew upgrade, run `micguard install` again to update the
      independent copy used by your login helper. Existing settings are preserved.

      Before uninstalling the formula, remove the login helper if no longer wanted:
        micguard uninstall
    EOS
  end

  test do
    assert_match "Mic Guard", shell_output("#{bin}/micguard help")
    stage = testpath/"staged home & paths"
    system bin/"micguard", "install", "--stage-root", stage,
           "--blocked-input-uid", "test-headset", "--preferred-input-uid", "test-mic"
    assert_path_exists stage/"Library/LaunchAgents/local.zonevibe.micguard.plist"
    assert_path_exists stage/"Library/Application Support/ZoneVibeMicGuard/micguard"
  end
end
