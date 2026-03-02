cask "poised-wallpaper" do
  version "1.0.0"
  sha256 "17ea7bd04734ea71e9d65c7a3064fa36f7130e0de143aafdfdbe4b1fa39e844c"

  url "https://github.com/PoisedWallpaper/app/releases/download/v#{version}/PoisedWallpaper-#{version}.dmg"
  name "PoisedWallpaper"
  desc "Animated video and static image desktop wallpapers for macOS"
  homepage "https://github.com/PoisedWallpaper/app"

  depends_on macos: ">= :ventura"

  app "PoisedWallpaper.app"

  zap trash: [
    "~/Library/Preferences/com.poised.wallpaper.plist",
    "~/Library/LaunchAgents/com.poised.wallpaper.autostart.plist",
    "~/Movies/PoisedWallpaper",
  ]
end
