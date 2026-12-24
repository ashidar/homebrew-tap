class Ogee < Formula
  desc "Terminal workspace for browsing, editing and committing"
  homepage "https://github.com/ashidar/ogee"
  url "https://github.com/ashidar/ogee/releases/download/v2.4.0/ogee-v2.4.0-universal-apple-darwin.tar.gz"
  sha256 "4def0d036f91f5a701e1d5a6ec10e04ce85bc0359f7824fbe6aa4b4392336701"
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
