class Ongit < Formula
  desc "Terminal UI for staging, reviewing and committing git changes"
  homepage "https://github.com/ashidar/ongit"
  url "https://github.com/ashidar/ongit/releases/download/v0.4.0/ongit-v0.4.0-universal-apple-darwin.tar.gz"
  sha256 "73a7cb4cef4c5a4dbfa2ba9981bbdd01d5110acde50e6cb5ba8b9800493d3531"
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
