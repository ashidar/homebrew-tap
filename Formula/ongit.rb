class Ongit < Formula
  desc "Terminal UI for the git Source Control workflow and file editing"
  homepage "https://github.com/ashidar/ongit"
  url "https://github.com/ashidar/ongit/releases/download/v1.4.0/ongit-v1.4.0-universal-apple-darwin.tar.gz"
  sha256 "50f10d62e27eba2c01a75dd263b0323f695d6cb92c3aab821148c76c4179c467"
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
