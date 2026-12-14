class Ongit < Formula
  desc "Terminal UI for the git Source Control workflow and file editing"
  homepage "https://github.com/ashidar/ongit"
  url "https://github.com/ashidar/ongit/releases/download/v1.2.3/ongit-v1.2.3-universal-apple-darwin.tar.gz"
  sha256 "b1a2baa679f7c0b17e69570548ab5d993e9c6f7474d5c5cc4afd13c5e0f49c86"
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
