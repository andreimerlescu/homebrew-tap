class Sovereign < Formula
  desc "Command center for distributed multi-region Lemmings load testing"
  homepage "https://github.com/andreimerlescu/sovereign"
  version "0.0.1"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  head do
    url "https://github.com/andreimerlescu/sovereign.git", branch: "main"
    depends_on "go" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/andreimerlescu/sovereign/releases/download/v#{version}/sovereign-darwin-arm64",
          using: :nounzip
      sha256 "337fab151bca12b70c8b83e523206c6d83050b906c46116739c8d8416793fd8c"
    end

    on_intel do
      url "https://github.com/andreimerlescu/sovereign/releases/download/v#{version}/sovereign-darwin-amd64",
          using: :nounzip
      sha256 "436b97593d0b00878d91a08d85ed9b1ec769364b32586b8fbb7efd13a52740ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreimerlescu/sovereign/releases/download/v#{version}/sovereign-linux-arm64",
          using: :nounzip
      sha256 "6b8b3f5da74b6f2522919ae72445e5c4f2d89cf9ad452de3710528af8d242826"
    end

    on_intel do
      url "https://github.com/andreimerlescu/sovereign/releases/download/v#{version}/sovereign-linux-amd64",
          using: :nounzip
      sha256 "fbc90dc92de0a171f806ff30e27f39dfa46fbcf6f1969d30c7efc8c7740f8b13"
    end
  end

  def install
    if build.head?
      system "go", "build", *std_go_args(ldflags: "-s -w"), "."
    else
      os = OS.mac? ? "darwin" : "linux"
      arch = Hardware::CPU.arm? ? "arm64" : "amd64"
      bin.install "sovereign-#{os}-#{arch}" => "sovereign"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sovereign -version")
  end
end
