cask "lofloccus" do
  version "1.4.3"
  sha256 "6a054d2c3d6f61d7ed4a35554a4505f70d9715cfa081cb1a98fd82f4a9be21d4"

  url "https://github.com/TCB13/LoFloccus/releases/download/#{version}/LoFloccus-#{version.dots_to_hyphens}-macOS.zip"
  name "LoFloccus"
  desc "Sync Floccus bookmarks to a local folder or any cloud service"
  homepage "https://github.com/TCB13/LoFloccus"

  livecheck do
    url "https://api.github.com/repos/TCB13/LoFloccus/releases"
    strategy :json do |json|
      json.filter_map do |release|
        next if release["draft"] || release["prerelease"]
        next unless release["assets"]&.any? { |asset| asset["name"]&.match?(/macOS\.zip\z/i) }

        release["tag_name"]
      end
    end
  end

  depends_on :macos

  app "LoFloccus.app"

  zap trash: "~/Library/Preferences/LoFloccus"

  caveats do
    requires_rosetta
  end
end
