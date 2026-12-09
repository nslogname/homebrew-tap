cask "jdk-manager" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "d95c3a117949293498ebaab539ebd6dcc6b1579461147bbdfb2270ffad4441c4",
         intel: "1a09ef49404a461c52b51d4ef59074843a2fcf31153e0ebe58daaeb06ff24f8d"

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
