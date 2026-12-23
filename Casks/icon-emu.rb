cask "icon-emu" do
  version "2.4.0"
  sha256 "12658ed1adc005c78d9a1babf7bb0b29ab79ecb11ee27f0aca3bdcaa04301da9"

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
