# vim: set ft=ruby :
class Iftttnotify < Formula
  desc "Send IFTTT Webhooks notifications from the command line"
  url "https://github.com/remino/remtools/releases/download/iftttnotify@2.1.0/iftttnotify@2.1.0.tar.gz"
  sha256 "d72f64ddc452ca2d4d39ac301eca95caa0ec67fab8b1a8d53e56ad952d2c030a"
  license "ISC"
  homepage "https://github.com/remino/remtools/tree/main/iftttnotify"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "iftttnotify"
    man1.install "man/iftttnotify.1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/iftttnotify -v")
  end
end
