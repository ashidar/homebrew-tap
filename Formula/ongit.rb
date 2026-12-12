class Ongit < Formula
  desc "Terminal UI for the git Source Control workflow and file editing"
  homepage "https://github.com/ashidar/ongit"
  url "https://github.com/ashidar/ongit/releases/download/v1.2.0/ongit-v1.2.0-universal-apple-darwin.tar.gz"
  sha256 "f2362fbbde5262c40729f9b65cc0f9dd8e30649ce8732dd754608b20575ab93a"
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
