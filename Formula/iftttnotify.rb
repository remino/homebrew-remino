# vim: set ft=ruby :
class Iftttnotify < Formula
  desc "Send IFTTT Webhooks notifications from the command line"
  url "https://github.com/remino/remtools/releases/download/iftttnotify@2.0.0/iftttnotify@2.0.0.tar.gz"
  sha256 "3456858ac2fd42a736c885e9e6d3c4b7b0bf83ed29c72214d439545da0df616b"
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
