cask "spacedock" do
  version "0.4.1"
  sha256 "0aa347f2e403a441682718e13a8da6c1f07f8623db2d8985b119f514ee38128c"

  url "https://github.com/WicioW/SpaceDock/releases/download/v#{version}/SpaceDock-#{version}.dmg"
  name "SpaceDock"
  desc "Saves full-screen Spaces per monitor set and restores them"
  homepage "https://github.com/WicioW/SpaceDock"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "SpaceDock.app"

  zap trash: [
    "~/Library/Application Support/SpaceDock",
    "~/Library/Caches/io.github.wiciow.spacedock",
    "~/Library/HTTPStorages/io.github.wiciow.spacedock",
    "~/Library/HTTPStorages/io.github.wiciow.spacedock.binarycookies",
    "~/Library/Logs/SpaceDock.log",
    "~/Library/Preferences/io.github.wiciow.spacedock.plist",
  ]

  caveats <<~EOS
    SpaceDock is not notarized by Apple. On first launch macOS says it can't verify the app:
    click Done, then System Settings → Privacy & Security → Open Anyway.
  EOS
end
