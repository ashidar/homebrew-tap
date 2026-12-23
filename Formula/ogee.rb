class Ogee < Formula
  desc "Terminal workspace for browsing, editing and committing"
  homepage "https://github.com/ashidar/ogee"
  url "https://github.com/ashidar/ogee/releases/download/v2.2.0/ogee-v2.2.0-universal-apple-darwin.tar.gz"
  sha256 "837d359441f55c93eaf50fd371b7d7cdfff05773942f4b5c8cc1cc854ca7243f"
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
