cask "kofein" do
  version "1.6.3"
  sha256 "cac2cdc1a7f5dd82bc9212d2217f1652a2d260fa319efd122fd180dc7ff9512a"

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
