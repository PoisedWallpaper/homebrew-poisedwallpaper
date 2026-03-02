cask "poised-wallpaper" do
  version "1.0.0"
  sha256 "c68b1d99c181c86278e9066ccaf162f4afb46d01822b71860ae3663296de991f"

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
