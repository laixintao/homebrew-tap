cask "albumer" do
  version "1.0.5"
  sha256 "a6a07d9295ccccf72c210c7f393e714402ed68ab16096725eaa645b8a5ee79ce"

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
