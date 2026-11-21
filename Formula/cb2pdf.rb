# vim: set ft=ruby :
class Cb2pdf < Formula
  desc "Convert .cbz and .cbr comic archives to PDF."
  version "1.3.0"
  url "https://github.com/remino/remtools/releases/download/cb2pdf@1.3.0/cb2pdf@1.3.0.tar.gz"
  sha256 "82021551076fc6a22946aad5f94591c539aa9c28da423d1630b9bef9d6b2e0cb"
  license "ISC"
  homepage "https://github.com/remino/remtools"
  revision 1

  depends_on "bash"
  depends_on "7zip"
  depends_on "unar"
  depends_on "img2pdf"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "cb2pdf"
    man1.install "man/cb2pdf.1"
  end

  test do
    out = shell_output("#{bin}/cb2pdf -v")
    assert_match version.to_s, out
  end
end
