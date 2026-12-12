class Ongit < Formula
  desc "Terminal UI for the git Source Control workflow and file editing"
  homepage "https://github.com/ashidar/ongit"
  url "https://github.com/ashidar/ongit/releases/download/v1.0.0/ongit-v1.0.0-universal-apple-darwin.tar.gz"
  sha256 "3687247845722f0b83f6eb5174ca1453445617c4bb0901299a25731fe44002d8"
  license "MIT"

  depends_on "git"
  depends_on :macos

  def install
    bin.install "og"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/og --version")
  end
end
