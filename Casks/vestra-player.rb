cask "vestra-player" do
  version "0.11.18"
  sha256 "2814f2c634d0866fbce6c105c9e72c2ea2e3a2432e2e4147c4b7e7da713bbfc1"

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
