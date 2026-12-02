class ToktailCli < Formula
  desc "Headless CLI for Toktail local AI token counter and CSV/S3 proxy"
  homepage "https://github.com/playandprosper/toktail"
  url "https://github.com/playandprosper/toktail/archive/refs/tags/v0.0.2.tar.gz"
  sha256 "72eb33f18a8a03f22e4516760bd45b9df94fb108d0d08c18abfd19dfbeb85506"
  license "Apache-2.0"
  head "https://github.com/playandprosper/toktail.git", branch: "master"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--no-default-features", *std_cargo_args
    mv bin/"Toktail", bin/"toktail.tmp"
    mv bin/"toktail.tmp", bin/"toktail"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/toktail --version")
  end
end
