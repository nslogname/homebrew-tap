cask "bartidy" do
  version "1.0.3"
  sha256 "53c8afca8b0066abfac8aab7a7f3cf8243eaa6edb889ecf3d0aed61162917cc9"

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
