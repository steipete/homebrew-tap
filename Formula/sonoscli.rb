class Sonoscli < Formula
  desc "Control Sonos speakers from the command-line"
  homepage "https://github.com/steipete/sonoscli"
  version "0.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.1/sonoscli_0.4.1_darwin_arm64.tar.gz"
      sha256 "04a99f8e3ff0ad4b21cf7d4b0cb749766c998a32c3f18e368e41300b2dce00ee"
    else
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.1/sonoscli_0.4.1_darwin_amd64.tar.gz"
      sha256 "d26e4907542a9321885e12fc177e0b90adc41e8ba5733143df4d776a26573114"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.1/sonoscli_0.4.1_linux_arm64.tar.gz"
      sha256 "bc21153cc48d994567764ec1dd712b09003d22da6359d441eeb6977eba8f62bd"
    else
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.1/sonoscli_0.4.1_linux_amd64.tar.gz"
      sha256 "ba9f3722bf707804eb7c3d222f27d03c3c2c84c1b3831ad383b2781af08553e1"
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
