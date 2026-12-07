cask "albumer" do
  version "1.0.6"
  sha256 "182d192faa862974d4d6f567da2c06e3fd9205cfdcdb701fe5d12d3c7a3b289b"

  url "https://github.com/laixintao/albumer/releases/download/v#{version}/Albumer-#{version}-macos-universal.dmg"
  name "Albumer"
  desc "Album library and playback controls for Spotify"
  homepage "https://github.com/laixintao/albumer"

  depends_on macos: :sequoia

  app "Albumer.app"

  uninstall quit: "app.albumer"

  zap trash: [
    "~/Library/Application Support/Albumer",
    "~/Library/Caches/app.albumer",
    "~/Library/Preferences/app.albumer.plist",
    "~/Library/Saved Application State/app.albumer.savedState",
  ]

  caveats <<~EOS
    Albumer requires your own Spotify Client ID and an eligible Premium account.
    Disconnect Spotify in Albumer before uninstalling to delete local credentials.

    Albumer is not signed with an Apple Developer ID or notarized by Apple.
    If macOS blocks the first launch, follow Apple's instructions:
      https://support.apple.com/en-us/102445
  EOS
end
