cask "krycommander" do
  version "1.3.0"
  sha256 "b8c6d2e86f4ce87512d7303c98234fd49d62c90888b5d4f04963066ef3c7b1de"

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
