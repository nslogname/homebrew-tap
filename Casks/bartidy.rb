cask "bartidy" do
  version "0.1.0"
  sha256 "b7c394dbd87ccb1fe0946573b7115040d82a19288ccea107b10495a774ccdc44"

  url "https://github.com/3499623985/BarTidy/releases/download/v#{version}/BarTidy-#{version}-macos-universal.dmg"
  name "BarTidy"
  desc "Lightweight macOS menu bar manager with a self-healing Watchdog"
  homepage "https://github.com/3499623985/BarTidy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "BarTidy.app"

  uninstall quit: "com.bartidy.app"

  zap trash: [
    "~/Library/Application Support/BarTidy",
    "~/Library/Preferences/com.bartidy.app.plist",
  ]
end
