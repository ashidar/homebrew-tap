class Inlinegit < Formula
  desc "Terminal UI for staging, reviewing and committing git changes"
  homepage "https://github.com/ashidar/inlinegit"
  url "https://github.com/ashidar/inlinegit/releases/download/v0.1.1/inlinegit-v0.1.1-universal-apple-darwin.tar.gz"
  sha256 "68ffc724c7938af9ce43a08c0187f0f5b0bf859640cad168feb04c9dd87b8911"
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
