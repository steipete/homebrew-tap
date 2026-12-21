class Songsee < Formula
  desc "Spectral visualization CLI for audio files"
  homepage "https://github.com/openclaw/songsee"
  url "https://github.com/openclaw/songsee/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "5513b18c3dc15d72487c095b3e5d192b34c2cf558aeb167b4692a43dd10c30eb"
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
