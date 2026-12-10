cask "kofein" do
  version "1.6.0"
  sha256 "41f07e8adce0f103c0b9ed4100c3dc163030f026b8d576001189430b0e09ed2d"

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
