cask "jdk-manager" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "055e82276c6c61d4b4e941a18b2cac0647739f7f2c5f6dd95839e828ce10f5f1",
         intel: "e7670d1ccb2c4c0eaf6f1cc5999f39048a38706b1052b7118794431f4f5d1f18"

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
