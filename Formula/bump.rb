class Bump < Formula
  desc "Semantic version bumper for VERSION, go.mod, package.json, and more"
  homepage "https://github.com/andreimerlescu/bump"
  version "1.1.0"
  license "Apache-2.0"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  head do
    url "https://github.com/andreimerlescu/bump.git", branch: "master"
    depends_on "go" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/andreimerlescu/bump/releases/download/v#{version}/bump-darwin-arm64",
          using: :nounzip
      sha256 "1a337fabffe689934cce33509661f591b65b3446893634d3de5dab16f8842b09"
    end

    on_intel do
      url "https://github.com/andreimerlescu/bump/releases/download/v#{version}/bump-darwin-amd64",
          using: :nounzip
      sha256 "2750ec871a9d161e16ec8c0f7c4c3b1099de4b5f56963015cf343153faa3b1aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andreimerlescu/bump/releases/download/v#{version}/bump-linux-arm64",
          using: :nounzip
      sha256 "1457d9c431d8ee9e9981174d9b19be37dcb1e68d1af21b53ad055c300c184bc4"
    end

    on_intel do
      url "https://github.com/andreimerlescu/bump/releases/download/v#{version}/bump-linux-amd64",
          using: :nounzip
      sha256 "5f504765ee8912a76ea07cb84b2df52d3a7e3f69a53b48d87e746ce93764d078"
    end
  end

  def install
    if build.head?
      system "go", "build", *std_go_args(ldflags: "-s -w"), "."
    else
      os = OS.mac? ? "darwin" : "linux"
      arch = Hardware::CPU.arm? ? "arm64" : "amd64"
      bin.install "bump-#{os}-#{arch}" => "bump"
    end
  end

  test do
    (testpath/"VERSION").write("v1.0.0\n")
    assert_match "v1.0.1", shell_output("#{bin}/bump -patch -in #{testpath}/VERSION")
  end
end
