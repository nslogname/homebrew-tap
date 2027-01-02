cask "bartidy" do
  version "1.2.1"
  sha256 "58b49977811a6e9f96889c311d6a09e7da02820fbaa47b2f4c031027167ce16f"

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
