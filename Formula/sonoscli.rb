class Sonoscli < Formula
  desc "Control Sonos speakers from the command-line"
  homepage "https://github.com/steipete/sonoscli"
  version "0.4.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.2/sonoscli_0.4.2_darwin_arm64.tar.gz"
      sha256 "a4469bd179e4ad563d5a0b43fc5feac6133f19f704844d3f86ea016b23589850"
    else
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.2/sonoscli_0.4.2_darwin_amd64.tar.gz"
      sha256 "bcf16f41fd1846c8d203a930b1600a6be45a16e92bb166524a946f0c17e46100"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.2/sonoscli_0.4.2_linux_arm64.tar.gz"
      sha256 "d37b8e6ea956e33d7a664dabde20a65ae30d632130cf7bc4c38205183db6a956"
    else
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.2/sonoscli_0.4.2_linux_amd64.tar.gz"
      sha256 "7a4a97bb193a7881eee7e2f1ca0f36ba77fbec5c698a6ef47faffad305a7981f"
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
