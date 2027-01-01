cask "bartidy" do
  version "1.1.0"
  sha256 "285fca67bcf575313cdc4637afdabfdbaf33ee651f87abbb5ad17e115ad472a5"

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
