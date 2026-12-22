class Camsnap < Formula
  desc "One command to grab frames, clips, or motion alerts from RTSP/ONVIF cams"
  homepage "https://github.com/steipete/camsnap"
  version "0.6.5"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/camsnap/releases/download/v0.6.5/camsnap_0.6.5_darwin_arm64.tar.gz"
      sha256 "1f6050e5c5707681970738382164b42ae4d593f8f828afa505056bf613ac8265"
    else
      url "https://github.com/steipete/camsnap/releases/download/v0.6.5/camsnap_0.6.5_darwin_amd64.tar.gz"
      sha256 "3f60b8545bcf3c3fbd8661c915e4ea62278db62169955a703b8222245792deca"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/steipete/camsnap/releases/download/v0.6.5/camsnap_0.6.5_linux_arm64.tar.gz"
      sha256 "0e88d4b79bd9bc1c4ec9683e6da34212a100d024895d8b85c673528009400830"
    else
      url "https://github.com/steipete/camsnap/releases/download/v0.6.5/camsnap_0.6.5_linux_amd64.tar.gz"
      sha256 "b14ea17ef4b4d3e4b6e5b8d2ec16315f66d2518326e2e355217fba2370a83470"
    end
  end

  def install
    bin.install "camsnap"
    prefix.install "LICENSE"
    prefix.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/camsnap --version")
  end
end
