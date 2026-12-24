cask "krycommander" do
  version "1.2.0"
  sha256 "7c508abe7eb4715b6c404c4abbb3225768c910da938f9ba5bfe35d1e3eb35ab6"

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
