class Ongit < Formula
  desc "Terminal UI for the git Source Control workflow and file editing"
  homepage "https://github.com/ashidar/ongit"
  url "https://github.com/ashidar/ongit/releases/download/v1.2.1/ongit-v1.2.1-universal-apple-darwin.tar.gz"
  sha256 "5818bc446a288d43959d6d987fab4ce4971248a5c4e3ca254d6e3fef4be3d3be"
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
