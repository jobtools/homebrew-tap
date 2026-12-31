cask "airpair-touch" do
  version "1.7.11"
  sha256 "e5fdc58cbed4d7dfc3f94672aa15ae84434e3010c600560f316ef07f440773e7"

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
