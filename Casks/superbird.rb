cask "superbird" do
  version "0.1.0-alpha.4"
  sha256 "173aae6ed7657c2ce61d5dd4a782aba60e95ea007c96bd6da5999077ee4bec52"

  url "https://github.com/CainCosta/Superbird/releases/download/v#{version}/Superbird-macOS-arm64.zip"
  name "Superbird"
  desc "Modular web browser built on Ladybird"
  homepage "https://github.com/CainCosta/Superbird"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[\w.]+)?)$/i)
    strategy :git
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Superbird.app"

  # Superbird is ad-hoc signed, not signed with an Apple Developer ID or notarized, so a quarantined copy
  # would be blocked by Gatekeeper. Installing from this tap is the opt-in, so clear the flag on the app.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Superbird.app"]
  end

  zap trash: [
    "~/Library/Application Support/Superbird",
    "~/Library/Caches/org.superbird.Superbird",
    "~/Library/Caches/Superbird",
    "~/Library/HTTPStorages/org.superbird.Superbird",
    "~/Library/Preferences/org.superbird.Superbird.plist",
    "~/Library/Preferences/Superbird",
    "~/Library/Saved Application State/org.superbird.Superbird.savedState",
  ]

  caveats <<~EOS
    Superbird is not signed with an Apple Developer ID or notarized. This cask removes
    the quarantine flag from Superbird.app after install so macOS will open it.
  EOS
end
