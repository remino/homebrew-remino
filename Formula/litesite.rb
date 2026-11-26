# vim: set ft=ruby :
class Litesite < Formula
  desc "Create and work with tiny static sites."
  url "https://github.com/remino/remtools/releases/download/litesite@2.6.0/litesite@2.6.0.tar.gz"
  sha256 "8cc43859e7a228df54a769d727f2891a2e2212f49b5c13915b0dd6124bcf1f55"
  license "ISC"
  homepage "https://github.com/remino/remtools/tree/main/litesite"

  depends_on "rust" => :build
  depends_on "imagemagick"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    system "cargo", "install", *std_cargo_args(root: libexec, path: ".")
    libexec.install "templates"

    (bin / "litesite").write_env_script libexec / "bin/litesite",
                                        LITESITE_TEMPLATE_DIR: libexec / "templates"
    man1.install "man/litesite.1"
  end

  test do
    out = shell_output("#{bin}/litesite -v")
    assert_match version.to_s, out

    system bin / "litesite", "new", "example", testpath / "example"
    assert_predicate testpath / "example/src/public/index.html", :exist?
  end
end
