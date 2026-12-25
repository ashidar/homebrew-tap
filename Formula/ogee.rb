class Ogee < Formula
  desc "Terminal workspace for browsing, editing and committing"
  homepage "https://github.com/ashidar/ogee"
  url "https://github.com/ashidar/ogee/releases/download/v2.6.1/ogee-v2.6.1-universal-apple-darwin.tar.gz"
  sha256 "12b27ddca5cd3e6c26afb24e9f9e1ab5492cf9c492b172086f42256e4a33e811"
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
