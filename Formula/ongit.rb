class Ongit < Formula
  desc "Terminal UI for staging, reviewing and committing git changes"
  homepage "https://github.com/ashidar/ongit"
  url "https://github.com/ashidar/ongit/releases/download/v0.5.0/ongit-v0.5.0-universal-apple-darwin.tar.gz"
  sha256 "4a891d86e5daf633fa931caa6c3ad890e77a1ba8028e38b28f6f98d11b03507f"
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
