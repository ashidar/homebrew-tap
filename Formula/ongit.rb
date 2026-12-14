class Ongit < Formula
  desc "Terminal UI for the git Source Control workflow and file editing"
  homepage "https://github.com/ashidar/ongit"
  url "https://github.com/ashidar/ongit/releases/download/v1.2.2/ongit-v1.2.2-universal-apple-darwin.tar.gz"
  sha256 "08cb5c4512e223dd5d1eefbfce97a07a0d8c036c195549801c95e6c90536e380"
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
