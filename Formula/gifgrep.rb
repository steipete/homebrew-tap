class Gifgrep < Formula
  desc "Grep the GIF. Stick the landing"
  homepage "https://github.com/steipete/gifgrep"
  version "0.4.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/gifgrep/releases/download/v0.4.7/gifgrep_0.4.7_darwin_arm64.tar.gz"
      sha256 "c0ff28428a6faf01207bf2f0df39e06d86a6f807c30feaf914a6b4ad0e3ce455"
    else
      url "https://github.com/steipete/gifgrep/releases/download/v0.4.7/gifgrep_0.4.7_darwin_amd64.tar.gz"
      sha256 "80e813e048094bcb0a8f16896005463fca95d49e0b3a6daf52cfede2f6b7f487"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/gifgrep/releases/download/v0.4.7/gifgrep_0.4.7_linux_arm64.tar.gz"
      sha256 "241510b29f65e16b0270ec6419fd730682fb1e2102965b6abf72345b7e513be4"
    else
      url "https://github.com/steipete/gifgrep/releases/download/v0.4.7/gifgrep_0.4.7_linux_amd64.tar.gz"
      sha256 "07d4a8cbeac125ba340a6d5e131e7f9b60629d7983507dea80ef39445c781f29"
    end
  end

  def install
    bin.install "gifgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gifgrep --version")
  end
end
