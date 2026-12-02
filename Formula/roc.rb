class Roc < Formula
  desc "Run AI coding agents inside disposable Docker containers with MCP gateway"
  homepage "https://github.com/andreimerlescu/roc"
  version "0.1.5"
  license "Apache-2.0"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  head do
    url "https://github.com/andreimerlescu/roc.git", branch: "master"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/andreimerlescu/roc/releases/download/v#{version}/roc-darwin-arm64",
          using: :nounzip
      sha256 "bd35d71d0f277148705cb3fad7ed82cbf127ccfd57f2f277cb2c660124faf7c8"
    end

    on_intel do
      url "https://github.com/andreimerlescu/roc/releases/download/v#{version}/roc-darwin-amd64",
          using: :nounzip
      sha256 "8e786e00d3306efe38b142ee5d37e07bef231949e10ec241d9436ae3ffdb2100"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreimerlescu/roc/releases/download/v#{version}/roc-linux-arm64",
          using: :nounzip
      sha256 "de4c192bec9a530b3f3b12d1acc324be4bdb49b94041c9623139331d770714b4"
    end

    on_intel do
      url "https://github.com/andreimerlescu/roc/releases/download/v#{version}/roc-linux-amd64",
          using: :nounzip
      sha256 "ba8986a802a9ad7857adadfe00aae0c0078c2634cc6a63084717c6e7f0ac5a11"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      os = OS.mac? ? "darwin" : "linux"
      arch = Hardware::CPU.arm? ? "arm64" : "amd64"
      bin.install "roc-#{os}-#{arch}" => "roc"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/roc --version")
  end
end
