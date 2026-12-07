class Ongit < Formula
  desc "Terminal UI for staging, reviewing and committing git changes"
  homepage "https://github.com/ashidar/ongit"
  url "https://github.com/ashidar/ongit/releases/download/v0.3.0/ongit-v0.3.0-universal-apple-darwin.tar.gz"
  sha256 "816cc56632496656ef63681ea9a5c1da3f0cd03a0b5b5d649cb6e2fb99925466"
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
