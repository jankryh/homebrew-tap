cask "kofein" do
  version "1.6.1"
  sha256 "2a314e79d8dc3a3b812ba1c545b5c7e053b2d23cae5c391cc1ef0bc8f203e965"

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
