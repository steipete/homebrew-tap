class Camsnap < Formula
  desc "One command to grab frames, clips, or motion alerts from RTSP/ONVIF cams"
  homepage "https://github.com/steipete/camsnap"
  version "0.6.4"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/camsnap/releases/download/v0.6.4/camsnap_0.6.4_darwin_arm64.tar.gz"
      sha256 "3ad20325f002a02a87b13a5557d0484008d71ed471240ecc45fa9d91b28328fe"
    else
      url "https://github.com/steipete/camsnap/releases/download/v0.6.4/camsnap_0.6.4_darwin_amd64.tar.gz"
      sha256 "dc1a8078f129cec0edd0ea02cef09494aaa7439bb42d44301ea75180bd2a1a22"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/steipete/camsnap/releases/download/v0.6.4/camsnap_0.6.4_linux_arm64.tar.gz"
      sha256 "7cc874d4477f34ea697c72ac2c54db64470030e5f55bbd1e519e11aef0ebe925"
    else
      url "https://github.com/steipete/camsnap/releases/download/v0.6.4/camsnap_0.6.4_linux_amd64.tar.gz"
      sha256 "a35d10b3e0c8c12b94fc5652449f48782ef3fcee1625cb929983cf5e0a4e2ea3"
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
