class Canvas < Formula
  desc "Visual workspace for agents"
  homepage "https://github.com/steipete/canvas"
  version "0.2.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/canvas/releases/download/v#{version}/canvas_#{version}_darwin_arm64.tar.gz"
      sha256 "12eafe4f7123ba02af4e2d58cd3ce23f8f92243014ea73c80310201a05a173f5"
    else
      url "https://github.com/steipete/canvas/releases/download/v#{version}/canvas_#{version}_darwin_amd64.tar.gz"
      sha256 "9e1a8c35ac7205377330e1b0a8fe9afc3a444a6338531193063133933901b171"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/canvas/releases/download/v#{version}/canvas_#{version}_linux_arm64.tar.gz"
      sha256 "77231ffe9c631d1c1db19ed9ab821c1bd08192629b073bbfc64ec7ba0ba92046"
    else
      url "https://github.com/steipete/canvas/releases/download/v#{version}/canvas_#{version}_linux_amd64.tar.gz"
      sha256 "08b01d843b063af78015dada0c6b909dd680bf0b445fb6d58ad0492decc7679c"
    end
  end

  def install
    bin.install "canvas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canvas --version")
  end
end
