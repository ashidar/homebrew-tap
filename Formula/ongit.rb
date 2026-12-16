class Ongit < Formula
  desc "Terminal UI for the git Source Control workflow and file editing"
  homepage "https://github.com/ashidar/ongit"
  url "https://github.com/ashidar/ongit/releases/download/v1.2.4/ongit-v1.2.4-universal-apple-darwin.tar.gz"
  sha256 "d1d6859e12c4b5634e86df1f042742b762efe710cde44071e4f0688ecf1ebe64"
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
