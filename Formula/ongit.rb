class Ongit < Formula
  desc "Terminal UI for the git Source Control workflow and file editing"
  homepage "https://github.com/ashidar/ongit"
  url "https://github.com/ashidar/ongit/releases/download/v1.1.0/ongit-v1.1.0-universal-apple-darwin.tar.gz"
  sha256 "ea5c20c0e5ec0608a11ec24d7ab3c3c8a6df23e7a50008ca93777d5901481e51"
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
