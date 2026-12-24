cask "krycommander" do
  version "1.1.0"
  sha256 "e1bdf68c3dced9138ca7fd78dd986383477b4bf211e41d6adf0494f7599307b0"

  url "https://github.com/jankryh/krycommander/releases/download/v#{version}/KryCommander-#{version}.dmg"
  name "KryCommander"
  desc "Keyboard-first two-pane file manager"
  homepage "https://github.com/jankryh/krycommander"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "KryCommander.app"

  uninstall quit: "dev.kryhut.KryCommander"

  zap trash: [
    "~/Library/Application Support/KryCommander",
    "~/Library/Preferences/dev.kryhut.KryCommander.plist",
    "~/Library/Saved Application State/dev.kryhut.KryCommander.savedState",
  ]
end
