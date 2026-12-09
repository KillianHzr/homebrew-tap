cask "tokedex" do
  version :latest
  sha256 :no_check

  url "https://github.com/KillianHzr/Tokedex/releases/latest/download/Tokedex.zip"
  name "Tokedex"
  desc "Token tracker for the menu bar that hatches Pokémon from your usage"
  homepage "https://github.com/KillianHzr/Tokedex"

  auto_updates true
  depends_on macos: :sonoma

  app "Tokedex.app"

  # Not notarized: without this, macOS stops the first opening.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Tokedex.app"],
        sudo: false
  end

  uninstall quit: "io.github.killianhzr.tokedex"

  zap trash: [
    "~/Library/Application Support/Tokedex",
    "~/Library/Logs/Tokedex-update.log",
    "~/Library/Logs/Tokedex.crash.log",
    "~/Library/Logs/Tokedex.log",
    "~/Library/Logs/Tokedex.running",
    "~/Library/Preferences/io.github.killianhzr.tokedex.plist",
  ]
end
