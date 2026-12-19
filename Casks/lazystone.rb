cask "lazystone" do
  version "1.0.0"
  sha256 "a20653b1aefc0ee9acfa3a13f5009fda9b50e936de78d6575925d64545692244"

  url "https://github.com/jobtools/homebrew-tap/releases/download/lazystone-v#{version}/LazyStone-#{version}.dmg"
  name "LazyStone"
  desc "Stone that holds the mouse button down on a YouTube video for 2x speed"
  homepage "https://apps.sskplay.com/lazystone/"

  depends_on macos: :sonoma

  app "LazyStone.app"

  uninstall quit: "com.sskplay.lazystone"

  zap trash: "~/Library/Preferences/com.sskplay.lazystone.plist"

  caveats <<~CAVEATS
    LazyStone needs Accessibility permission to press on YouTube pages.
  CAVEATS
end
