class Inlinegit < Formula
  desc "Terminal UI for the git source control workflow, including fetch and push"
  homepage "https://github.com/ashidar/inlinegit"
  url "https://github.com/ashidar/inlinegit/releases/download/v0.2.0/inlinegit-v0.2.0-universal-apple-darwin.tar.gz"
  sha256 "b538979a28631201cd5f84eb4910be7d8556b95a2458cc537195c4d7c7c3a7cb"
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
