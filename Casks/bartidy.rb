cask "bartidy" do
  version "1.0.2"
  sha256 "0fd3a771518691e2837f6d6442a0a34548fc2ccd0832447245fe0b5f569a6d59"

  url "https://github.com/nslogname/BarTidy/releases/download/v#{version}/BarTidy-#{version}-macos-universal.dmg"
  name "BarTidy"
  desc "Lightweight menu bar manager with a self-healing Watchdog"
  homepage "https://github.com/nslogname/BarTidy"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "BarTidy.app"

  uninstall quit: "com.bartidy.app"

  zap trash: [
    "~/Library/Application Support/BarTidy",
    "~/Library/Preferences/com.bartidy.app.plist",
  ]
end
