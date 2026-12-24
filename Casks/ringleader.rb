cask "ringleader" do
  version "1.4.10"
  sha256 :no_check

  url "https://app.ringleader.dev/downloads/public/ringleader.pkg"
  name "Ringleader"
  desc "Manager for local and cloud development workstations"
  homepage "https://ringleader.dev/"

  livecheck do
    url :url
    strategy :header_match
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  pkg "Ringleader-#{version}.pkg"

  # The download URL is unversioned, so Homebrew's cache can keep a stale
  # filename from a previous version. Normalize the staged pkg's name.
  preflight_steps do
    unless_path_exists "Ringleader-#{version}.pkg", base: :staged_path do
      move "*.pkg", "Ringleader-#{version}.pkg",
           source_base: :staged_path, target_base: :staged_path, source_glob: true
    end
  end

  uninstall launchctl: "dev.ringleader.default-docker-socket",
            quit:      "dev.ringleader.app",
            script:    {
              executable: "/Applications/Ringleader.app/Contents/Resources/bin/rl",
              args:       ["self", "uninstall", "--yes"],
            },
            pkgutil:   "dev.ringleader.app"

  zap trash: [
    "~/.ringleader",
    "~/Library/Caches/dev.ringleader.app",
    "~/Library/Caches/ringleader",
    "~/Library/Preferences/dev.ringleader.app.plist",
    "~/Library/WebKit/dev.ringleader.app",
  ]
end
