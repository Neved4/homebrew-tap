cask "pear-desktop" do
  arch arm: "-arm64"

  version "3.12.1"
  sha256 arm:          "81392bd1e1dfe56befa7373c4b0a31fe8972cc6bb36edc55aa923dde183bce78",
         intel:        "573021f8fd8c9fad4c38b65d17de007f6a973ada66aa931a03d8bc028b009ee9",
         arm64_linux:  "0", # workaround for brew bug https://github.com/orgs/Homebrew/discussions/6008, https://github.com/Homebrew/homebrew-cask/issues/205491
         x86_64_linux: "0"

  url "https://github.com/pear-devs/pear-desktop/releases/download/v#{version}/YouTube-Music-#{version}#{arch}.dmg"
  name "Pear Desktop"
  desc "YouTube Music desktop app"
  homepage "https://github.com/pear-devs/pear-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "YouTube Music.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "/Applications/YouTube Music.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.github.th-ch.youtube-music.sfl*",
    "~/Library/Preferences/com.github.th-ch.youtube-music.plist",
  ]
end
