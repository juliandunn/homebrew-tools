cask "icon-emu" do
  version "2.2.0"
  sha256 "57311dae33855a0aa64ed1bc332a3e37ed7dc2f8503023b43f28aec9fcffd2be"

  url "https://github.com/danifunker/icon-emu/releases/download/v#{version}/ICON-emu-gui-macos-universal-#{version}.dmg"
  name "ICON Emulator"
  desc "Emulator for the Unisys ICON educational computer"
  homepage "https://github.com/danifunker/icon-emu"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "ICON Emulator.app"

  zap trash: [
    "~/Library/Application Support/ICON Emulator",
    "~/Library/Preferences/io.github.danifunker.icon-emu.plist",
    "~/Library/Saved Application State/io.github.danifunker.icon-emu.savedState",
  ]
end
