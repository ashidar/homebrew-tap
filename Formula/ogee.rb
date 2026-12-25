class Ogee < Formula
  desc "Terminal workspace for browsing, editing and committing"
  homepage "https://github.com/ashidar/ogee"
  url "https://github.com/ashidar/ogee/releases/download/v2.5.0/ogee-v2.5.0-universal-apple-darwin.tar.gz"
  sha256 "6e006489897c6f35181df58162b184e274e9805cf6dc877cbfa97998095e5f09"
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
