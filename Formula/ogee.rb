class Ogee < Formula
  desc "Terminal workspace for browsing, editing and committing"
  homepage "https://github.com/ashidar/ogee"
  url "https://github.com/ashidar/ogee/releases/download/v2.1.0/ogee-v2.1.0-universal-apple-darwin.tar.gz"
  sha256 "7bcc46888f3d18c716aa370cb4f3dc441ae6379827c014990b1aee05cb5b3fa6"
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
