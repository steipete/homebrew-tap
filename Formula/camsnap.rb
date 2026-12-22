class Camsnap < Formula
  desc "One command to grab frames, clips, or motion alerts from RTSP/ONVIF cams"
  homepage "https://github.com/steipete/camsnap"
  version "0.6.6"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/camsnap/releases/download/v0.6.6/camsnap_0.6.6_darwin_arm64.tar.gz"
      sha256 "c59ffac07e02606a3fe392ae023f8f18dedafb8b15ef1d18f59bf4f9a99fde4f"
    else
      url "https://github.com/steipete/camsnap/releases/download/v0.6.6/camsnap_0.6.6_darwin_amd64.tar.gz"
      sha256 "3f3101b28d889cfb458f763e2b5ec9ec9d9fed5cdd7e86541fa60b15fa5d9024"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/steipete/camsnap/releases/download/v0.6.6/camsnap_0.6.6_linux_arm64.tar.gz"
      sha256 "1fb49c4adc5497a6fe7896e6aa0ecb661659b5aa2ebaf498739a63dc1ba8bbff"
    else
      url "https://github.com/steipete/camsnap/releases/download/v0.6.6/camsnap_0.6.6_linux_amd64.tar.gz"
      sha256 "79403eefefba2c8e90e15e02e374520c6dc9373ab392fd1a100ff4b28c470906"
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
