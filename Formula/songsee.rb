class Songsee < Formula
  desc "Spectral visualization CLI for audio files"
  homepage "https://github.com/openclaw/songsee"
  url "https://github.com/openclaw/songsee/archive/refs/tags/v0.1.6.tar.gz"
  sha256 "e695ab169d9b9ef540fcb8053dfcf87bc4f8067c5217d7142b683efa40b8f62c"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=v#{version}"
    system "go", "build", *std_go_args(output: bin/"songsee", ldflags:), "./cmd/songsee"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/songsee --version")
  end
end
