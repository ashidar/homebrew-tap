class Ogee < Formula
  desc "Terminal workspace for browsing, editing and committing"
  homepage "https://github.com/ashidar/ogee"
  url "https://github.com/ashidar/ogee/releases/download/v2.0.0/ogee-v2.0.0-universal-apple-darwin.tar.gz"
  sha256 "a97a3f4aeaea105a8ad0c9e29cdd236a6d0a51c6629a2eab3d67d048fea24a41"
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
