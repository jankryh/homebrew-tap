cask "kofein" do
  version "1.5.0"
  sha256 "75bc4e43c6562c701037be6c068f8221e911ef5274c22c80019adf3e7ef59504"

  url "https://github.com/jankryh/kofein/releases/download/v#{version}/Kofein-#{version}.zip"
  name "Kofein"
  desc "Menu bar app that keeps your Mac awake, including with the lid closed"
  homepage "https://github.com/jankryh/kofein"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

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
