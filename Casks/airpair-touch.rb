cask "airpair-touch" do
  version "1.7.13"
  sha256 "42b4e30265187dd4f9d913f6f8129e9a45187fbc72b6b71a64e20472e7e1dccb"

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
