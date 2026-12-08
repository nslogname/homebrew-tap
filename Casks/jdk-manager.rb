cask "jdk-manager" do
  arch arm: "aarch64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "8c62039797558315fa7cefe93f975ca03310aa7d5d353cbe41ee6fea1db70409",
         intel: "42d821e90e22549572c12151c233afa18e5e05b79c4dd2eaa787001ce567ea9d"

  url "https://github.com/nslogname/jdk-manager/releases/download/v#{version}/JDK-Manager-#{version}-macos-#{arch}.dmg"
  name "JDK Manager"
  desc "Lightweight desktop JDK version manager with a native Rust shim"
  homepage "https://github.com/nslogname/jdk-manager"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "JDK Manager.app"

  uninstall quit: "com.nslogname.jdk-manager"

  zap trash: [
    "~/.jdkm",
    "~/Library/Application Support/com.nslogname.jdk-manager",
    "~/Library/Caches/com.nslogname.jdk-manager",
    "~/Library/Preferences/com.nslogname.jdk-manager.plist",
    "~/Library/WebKit/com.nslogname.jdk-manager",
  ]
end
