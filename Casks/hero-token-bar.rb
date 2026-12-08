cask "hero-token-bar" do
  version :latest
  sha256 :no_check

  url "https://github.com/KillianHzr/HeroTokenBar/releases/latest/download/HeroTokenBar.zip"
  name "HeroTokenBar"
  desc "Token tracker for the menu bar, with an RPG living in it"
  homepage "https://github.com/KillianHzr/HeroTokenBar"

  auto_updates true
  depends_on macos: :sonoma

  app "HeroTokenBar.app"

  # Not notarized: without this, macOS stops the first opening.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/HeroTokenBar.app"],
        sudo: false
  end

  uninstall quit: "io.github.killianhzr.herotokenbar"

  zap trash: [
    "~/Library/Application Support/HeroTokenBar",
    "~/Library/Logs/HeroTokenBar.log",
    "~/Library/Preferences/io.github.killianhzr.herotokenbar.plist",
  ]
end
