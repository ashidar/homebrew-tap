class Ogee < Formula
  desc "Terminal workspace for browsing, editing and committing"
  homepage "https://github.com/ashidar/ogee"
  url "https://github.com/ashidar/ogee/releases/download/v2.6.0/ogee-v2.6.0-universal-apple-darwin.tar.gz"
  sha256 "927ffd383ece55245dc3a2b56120c9f15eaadadb04aa3ec809db49ce23af7f12"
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
