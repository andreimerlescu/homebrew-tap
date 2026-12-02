class Igo < Formula
  desc "Install and manage multiple Go toolchains cleanly without system conflicts"
  homepage "https://github.com/andreimerlescu/igo"
  version "1.1.0"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/andreimerlescu/igo/releases/download/v#{version}/igo-darwin-arm64",
          using: :nounzip
      sha256 "0b6c7273363c4aef80f0e14e6c6e35dd6fab26954b18ddaf6095a2284d664a6e"
    end

    on_intel do
      url "https://github.com/andreimerlescu/igo/releases/download/v#{version}/igo-darwin-amd64",
          using: :nounzip
      sha256 "b0e95697e7dccadd74b5746875269e485010599b73236f09d0253b4d7746ae7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreimerlescu/igo/releases/download/v#{version}/igo-linux-arm64",
          using: :nounzip
      sha256 "e605d76bb7e403507b6b52cf839ae22ddf0610b6b57d87fb09995199c0164788"
    end

    on_intel do
      url "https://github.com/andreimerlescu/igo/releases/download/v#{version}/igo-linux-amd64",
          using: :nounzip
      sha256 "316018515f2bb088bca43b10992a974095f25ac702eeea70541ad3a079963eca"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "igo-#{os}-#{arch}" => "igo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/igo -v")
  end
end
