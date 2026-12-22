class Gifgrep < Formula
  desc "Grep the GIF. Stick the landing"
  homepage "https://github.com/steipete/gifgrep"
  version "0.4.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/gifgrep/releases/download/v0.4.8/gifgrep_0.4.8_darwin_arm64.tar.gz"
      sha256 "b4b58b025d752573474bf4dd4a0ffcd5b08ada0fb4fa8ac841e3e68494fc64f8"
    else
      url "https://github.com/steipete/gifgrep/releases/download/v0.4.8/gifgrep_0.4.8_darwin_amd64.tar.gz"
      sha256 "5f2db123a12e8f4161152b5a3c78e51dc3e4605a1283d26477f12df2a3a688b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/gifgrep/releases/download/v0.4.8/gifgrep_0.4.8_linux_arm64.tar.gz"
      sha256 "a315d307fffdc92746b86c750f083d8f98b21906c8ebf201b6bf588d4697725e"
    else
      url "https://github.com/steipete/gifgrep/releases/download/v0.4.8/gifgrep_0.4.8_linux_amd64.tar.gz"
      sha256 "855086ca8f3ffed9124679bd918b194849a9e99b3c3a9da8be12b7ee3d2087a2"
    end
  end

  def install
    bin.install "gifgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gifgrep --version")
  end
end
