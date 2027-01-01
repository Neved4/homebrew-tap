cask "spacestation14" do
  version "0.41.1"
  sha256 "0912279b71271e3ce8c073657638fa5d03a52d0e21e22f0bdfb578749460e980"

  url "https://github.com/space-wizards/SS14.Launcher/releases/download/v#{version}/SS14.Launcher_macOS.zip"
  name "Space Station 14 Launcher"
  desc "Launcher for Space Station 14 game"
  homepage "https://spacestation14.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Space Station 14 Launcher.app"
end
