cask "airplay-touch" do
  version "1.7.12"
  sha256 "83bd7afdb32099e95543f3ac7f8330d5cd713be59f3cc1ba3cb761e65ec6b8c2"

  url "https://github.com/jobtools/homebrew-tap/releases/download/airpair-touch-v#{version}/AirPair-Touch-#{version}.dmg"
  name "AirPair Touch"
  desc "Screen mirroring receiver companion that pairs with the Android app"
  homepage "https://apps.sskplay.com/airpair/"

  depends_on macos: :sequoia

  app "AirPair Touch.app"

  uninstall quit: "com.airplaytouch.companion"

  caveats <<~CAVEATS
    The companion needs Accessibility permission to forward touch events.
  CAVEATS

  zap trash: [
    "~/Library/Application Support/AirPair Touch",
    "~/Library/Application Support/AirPlay Touch",
  ]
end
