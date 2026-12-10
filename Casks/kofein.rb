cask "kofein" do
  version "1.6.2"
  sha256 "9efdc137d50c3a59ebd2a2619af7c0058ef29ca2ea751c18edc322fd4ff42dbe"

  url "https://github.com/jankryh/kofein/releases/download/v#{version}/Kofein-#{version}.zip"
  name "Kofein"
  desc "Keep-awake menu bar utility with a safe closed-lid mode"
  homepage "https://github.com/jankryh/kofein"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Kofein.app"
  binary "#{appdir}/Kofein.app/Contents/Resources/kofein"

  uninstall quit: "cz.kryhut.kofein"

  zap trash: [
    "~/Library/Application Support/Kofein",
    "~/Library/Preferences/cz.kryhut.kofein.plist",
  ]

  caveats <<~EOS
    Optional: passwordless closed-lid mode needs a narrowly scoped sudoers rule, see
      https://github.com/jankryh/kofein#closed-lid-mode-without-a-password-prompt
  EOS
end
