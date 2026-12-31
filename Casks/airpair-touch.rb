cask "airpair-touch" do
  version "1.7.15"
  sha256 "3b60ac9ac1ef8b40aa1d03f84ce06799328c53b994f020145718d8a316722a42"

  url "https://github.com/jobtools/homebrew-tap/releases/download/airpair-touch-v#{version}/AirPair-Touch-#{version}.dmg"
  name "AirPair Touch"
  desc "Screen mirroring receiver companion that pairs with the Android app"
  homepage "https://apps.sskplay.com/airpair/"

  auto_updates true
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
