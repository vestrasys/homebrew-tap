cask "vestra-player" do
  version "0.11.19"
  sha256 "9a7ca6fe2940667be797e19f36282e78b2a0b0d9945e03479be5db417024be1e"

  url "https://github.com/vestrasys/vestra-player/releases/download/v#{version}/VestraPlayer-#{version}-macos-arm64.dmg",
      verified: "github.com/vestrasys/vestra-player/"
  name "Vestra Player"
  desc "Media player built on mpv, extended with plugins"
  homepage "https://vestraplayer.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Vestra Player.app"

  zap trash: [
    "~/Library/Application Support/Vestra",
    "~/Library/Caches/Vestra",
    "~/Library/Preferences/com.vestraplayer.player.plist",
    "~/Library/Saved Application State/com.vestraplayer.player.savedState",
  ]
end
