class Ogee < Formula
  desc "Terminal workspace for browsing, editing and committing"
  homepage "https://github.com/ashidar/ogee"
  url "https://github.com/ashidar/ogee/releases/download/v2.3.1/ogee-v2.3.1-universal-apple-darwin.tar.gz"
  sha256 "5f44ba2c1fe6c8bf0453fd8f9e1e47d4252162767ac585570878efed35d432a3"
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
