class Inlinegit < Formula
  desc "Terminal UI for staging, reviewing and committing git changes"
  homepage "https://github.com/ashidar/inlinegit"
  url "https://github.com/ashidar/inlinegit/releases/download/v0.1.0/inlinegit-v0.1.0-universal-apple-darwin.tar.gz"
  sha256 "7e6414eb4720417eb36a246947ef876dd59c86c7c2fc85400d0d782c6bfca297"
  license "MIT"

  depends_on "git"
  depends_on :macos

  def install
    bin.install "inlinegit"
  end

  test do
    assert_match "inlinegit", shell_output("#{bin}/inlinegit --version")
  end
end
