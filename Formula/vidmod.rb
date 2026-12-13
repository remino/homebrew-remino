# vim: set ft=ruby :
class Vidmod < Formula
  desc "Video modification helpers."
  url "https://github.com/remino/remtools/releases/download/vidmod@3.3.0/vidmod@3.3.0.tar.gz"
  sha256 "ec6e764abd1930c166291179dc3303350f59dba9135ed9939831da77a1be7a1a"
  license "ISC"
  homepage "https://github.com/remino/remtools"

  depends_on "bash"
  depends_on "ffmpeg"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec / "vidmod" => "vidmod"
    bash_completion.install libexec / "completions/bash/vidmod" => "vidmod"
    zsh_completion.install libexec / "completions/zsh/_vidmod" => "_vidmod"
    fish_completion.install libexec / "completions/fish/vidmod.fish"
    man1.install Dir["#{libexec}/man/*.1"]
  end

  test do
    out = shell_output("#{bin}/vidmod -v")
    assert_match version.to_s, out
  end
end
