class Ogee < Formula
  desc "Terminal workspace for browsing, editing and committing"
  homepage "https://github.com/ashidar/ogee"
  url "https://github.com/ashidar/ogee/releases/download/v2.3.0/ogee-v2.3.0-universal-apple-darwin.tar.gz"
  sha256 "9b58cd375a2baa28e62786eef07388b17e4b7f3026619299a6505d973684828d"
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
