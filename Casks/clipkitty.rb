cask "clipkitty" do
  version "1.0.0"
  sha256 :no_check

  url "https://github.com/jul-sh/clipkitty/releases/download/v#{version}/ClipKitty.dmg"
  name "ClipKitty"
  desc "Efficient clipboard manager with search and preview"
  homepage "https://github.com/jul-sh/clipkitty"

  app "ClipKitty.app"

  postflight do
    system_command "xattr",
                   args: ["-rd", "com.apple.quarantine", "#{appdir}/ClipKitty.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/ClipKitty",
    "~/Library/Preferences/com.clipkitty.app.plist",
  ]
end
