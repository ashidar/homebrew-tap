class Ongit < Formula
  desc "Terminal UI for the git Source Control workflow and file editing"
  homepage "https://github.com/ashidar/ongit"
  url "https://github.com/ashidar/ongit/releases/download/v1.3.0/ongit-v1.3.0-universal-apple-darwin.tar.gz"
  sha256 "49892dbe1eecd22d9fb8bb7ed43b51dc6aa35fe6f21b0c1845d2ff84b4700448"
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
