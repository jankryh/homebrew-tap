cask "krycommander" do
  version "1.7.0"
  sha256 "5a77c77324f5d94d08a9eacdef78c676fe8b77263b893f3e563c1c8f33a9f365"

  url "https://github.com/jankryh/krycommander/releases/download/v#{version}/KryCommander-#{version}.dmg"
  name "KryCommander"
  desc "Keyboard-first two-pane file manager"
  homepage "https://github.com/jankryh/krycommander"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "KryCommander.app"

  uninstall quit: "dev.kryhut.KryCommander"

  zap trash: [
    "~/Library/Application Support/KryCommander",
    "~/Library/Preferences/dev.kryhut.KryCommander.plist",
    "~/Library/Saved Application State/dev.kryhut.KryCommander.savedState",
  ]
end
