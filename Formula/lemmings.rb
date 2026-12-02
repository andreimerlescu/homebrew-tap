class Lemmings < Formula
  desc "Stateful multi-protocol load testing and host capacity benchmarking tool"
  homepage "https://github.com/andreimerlescu/lemmings"
  version "2.1.0"
  license "Apache-2.0"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  head do
    url "https://github.com/andreimerlescu/lemmings.git", branch: "main"
    depends_on "go" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/andreimerlescu/lemmings/releases/download/v#{version}/lemmings-darwin-arm64",
          using: :nounzip
      sha256 "f47a6048c2360f1e75a84216ed9acda6de92437b6879e0b86b3e5cc06fd51ec2"
    end

    on_intel do
      url "https://github.com/andreimerlescu/lemmings/releases/download/v#{version}/lemmings-darwin-amd64",
          using: :nounzip
      sha256 "8fbc1c20e790c6df361700d031341e11acf867b2bb34df767eb1dac16db2b669"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreimerlescu/lemmings/releases/download/v#{version}/lemmings-linux-arm64",
          using: :nounzip
      sha256 "1d782631700b63aaf3911429d26ebe4582ed05866b44554ab6a8dbf509e723d1"
    end

    on_intel do
      url "https://github.com/andreimerlescu/lemmings/releases/download/v#{version}/lemmings-linux-amd64",
          using: :nounzip
      sha256 "1e74b0d65c99927dfe1baccf569e69fce2009f11213a98d6713fb537b487b0bf"
    end
  end

  def install
    if build.head?
      ldflags = "-s -w -X github.com/andreimerlescu/lemmings/v2/internal/version.Build=v#{version}"
      system "go", "build", *std_go_args(ldflags:), "./cmd/lemmings"
    else
      os = OS.mac? ? "darwin" : "linux"
      arch = Hardware::CPU.arm? ? "arm64" : "amd64"
      bin.install "lemmings-#{os}-#{arch}" => "lemmings"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lemmings -version")
  end
end
