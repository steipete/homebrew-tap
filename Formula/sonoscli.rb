class Sonoscli < Formula
  desc "Control Sonos speakers from the command-line"
  homepage "https://github.com/steipete/sonoscli"
  version "0.4.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.3/sonoscli_0.4.3_darwin_arm64.tar.gz"
      sha256 "74d25ad2ed83fd99e5b6ec2e2a3678b02d7a7d2e0626c9ab0a9e0f5d851801f6"
    else
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.3/sonoscli_0.4.3_darwin_amd64.tar.gz"
      sha256 "d5eefa0539cdfe5a20435ef993b480c0dec2ac1b010e88c0216ca33184e3608b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.3/sonoscli_0.4.3_linux_arm64.tar.gz"
      sha256 "926bf4681ac6b309be50da565d6bebb78658a6fde4127945692ad3bddd9b190d"
    else
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.3/sonoscli_0.4.3_linux_amd64.tar.gz"
      sha256 "1b1ce5c2b91d418b27d570b29b1983a26ccadef36cdf0d0181a0694bc3bd149c"
    end
  end

  skip_clean "bin/sonos"

  def install
    bin.install "sonos"
  end

  test do
    assert_match "sonos #{version}", shell_output("#{bin}/sonos --version")
  end
end
