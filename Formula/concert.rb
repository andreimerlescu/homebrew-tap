class Concert < Formula
  desc "FIFO waiting room reverse proxy suite (concert, wpconcert, econcert & tools)"
  homepage "https://github.com/andreimerlescu/concert"
  url "https://github.com/andreimerlescu/concert/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "c7fdc7beb7b453f3df540b106f840caecf3e38b2d075cdafcd4bf658f77661f0"
  license "Apache-2.0"
  head "https://github.com/andreimerlescu/concert.git", branch: "master"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on "go" => :build

  def install
    ldflags = "-s -w"
    cache_ldflags = "-s -w -X main.Version=v#{version}"

    system "go", "build", "-buildvcs=false",
           *std_go_args(ldflags:, output: bin/"concert"), "./cmd/concert"
    system "go", "build", "-buildvcs=false", "-tags", "wordpress",
           *std_go_args(ldflags:, output: bin/"wpconcert"), "./cmd/wpconcert"
    system "go", "build", "-buildvcs=false", "-tags", "wordpress,enterprise",
           *std_go_args(ldflags:, output: bin/"econcert"), "./cmd/econcert"
    system "go", "build", "-buildvcs=false",
           *std_go_args(ldflags:, output: bin/"concert-kv"), "./cmd/concert-kv"
    system "go", "build", "-buildvcs=false",
           *std_go_args(ldflags: cache_ldflags, output: bin/"concert-cache"), "./cmd/concert-cache"
    system "go", "build", "-buildvcs=false",
           *std_go_args(ldflags:, output: bin/"concert-watchdog"), "./cmd/concert-watchdog"
    system "go", "build", "-buildvcs=false",
           *std_go_args(ldflags:, output: bin/"bench-concert"), "./cmd/bench-concert"
    system "go", "build", "-buildvcs=false",
           *std_go_args(ldflags:, output: bin/"concert-client"), "./cmd/concert-client"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/concert -version")
    assert_match version.to_s, shell_output("#{bin}/wpconcert -version")
    assert_match version.to_s, shell_output("#{bin}/econcert -version")
    assert_match version.to_s, shell_output("#{bin}/concert-kv -version")
    assert_match version.to_s, shell_output("#{bin}/concert-cache -version")
    assert_match version.to_s, shell_output("#{bin}/concert-watchdog -version")
    assert_predicate bin/"bench-concert", :executable?
    assert_predicate bin/"concert-client", :executable?
  end
end
