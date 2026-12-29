cask "bartidy" do
  version "1.0.0"
  sha256 "414239a888b8cb71ad9855e1c362f3bc48ef0cb1c0edf69110b1dc319f49949c"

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
