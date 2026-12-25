cask "krycommander" do
  version "1.4.0"
  sha256 "6ee86cef5023fdc5e03f3a20158270dfa7dc20ec62abf75e3da15298c309d470"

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
