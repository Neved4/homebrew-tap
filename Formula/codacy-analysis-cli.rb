class CodacyAnalysisCli < Formula
  desc "Codacy static analysis CLI"
  homepage "https://github.com/codacy/codacy-analysis-cli"
  url "https://github.com/codacy/codacy-analysis-cli/releases/download/7.10.7/codacy-analysis-cli-assembly.jar"
  sha256 "79d6f3d0c88bcdaeb229bedc4ab0e149b5b59c41f0d40fb4a6857b10fff131bd"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :git do |tags, regex|
      tags.filter_map do |tag|
        next if /^v?2\.0\.0$/.match?(tag)

        tag[regex, 1]
      end
    end
  end

  bottle do
    root_url "https://github.com/Neved4/homebrew-tap/releases/download/codacy-analysis-cli-7.10.7"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "111cdac5b371848ef417d281e9e9eac3765c62032228119082f93f571390b80e"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a39a33ba407e7de877d81f767cd6611e93bc2574b1fa0b77f6d04a073dd2e105"
  end

  depends_on "openjdk"

  def install
    libexec.install "codacy-analysis-cli-assembly.jar"
    bin.write_jar_script libexec/"codacy-analysis-cli-assembly.jar", "codacy-analysis-cli"
  end

  test do
    assert_match "Usage: codacy-analysis-cli", shell_output("#{bin}/codacy-analysis-cli --help 2>&1")
  end
end
