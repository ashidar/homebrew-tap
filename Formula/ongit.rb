class Ongit < Formula
  desc "Renamed to ogee: terminal workspace for browsing, editing and committing"
  homepage "https://github.com/ashidar/ogee"
  url "https://github.com/ashidar/ogee/releases/download/v1.4.0/ongit-v1.4.0-universal-apple-darwin.tar.gz"
  sha256 "50f10d62e27eba2c01a75dd263b0323f695d6cb92c3aab821148c76c4179c467"
  license "MIT"

  disable! date: "2026-12-23", because: "the project is now called ogee"

  depends_on "git"
  depends_on :macos

  def caveats
    <<~EOS
      ongit has been renamed to ogee. To move to the new formula:
        brew uninstall ongit
        brew install ashidar/tap/ogee
      Your configuration moves to ~/.config/ogee (the old file is read once).
    EOS
  end

  def install
    bin.install "og"
  end
end
