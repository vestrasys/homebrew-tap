cask "vestra-player" do
  version "0.11.15"
  sha256 "9d99f993bd190d959f10fc3c025046856e686980091f99a60ff0f175664c6521"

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
