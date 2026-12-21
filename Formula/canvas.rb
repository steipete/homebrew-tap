class Canvas < Formula
  desc "Visual workspace for agents"
  homepage "https://github.com/steipete/canvas"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/canvas/releases/download/v#{version}/canvas_#{version}_darwin_arm64.tar.gz"
      sha256 "7bb911e7930fd22f0b29cbe740976ce59242b4735f8ffbf210d80af87f293e47"
    else
      url "https://github.com/steipete/canvas/releases/download/v#{version}/canvas_#{version}_darwin_amd64.tar.gz"
      sha256 "8a5004f29f1af07692c9f94fb308af7578505e2a49acd7d78f724cd60c47e37f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/canvas/releases/download/v#{version}/canvas_#{version}_linux_arm64.tar.gz"
      sha256 "5eb839af394912f506c17d8d3dd3ced8f32beefb4c6bcd0be55ba6fe91289661"
    else
      url "https://github.com/steipete/canvas/releases/download/v#{version}/canvas_#{version}_linux_amd64.tar.gz"
      sha256 "b1c3bb8786dc0656cb5591407e024dfcd74cdaa81b05f504f9c7b5db2fc5ddc1"
    end
  end

  def install
    bin.install "canvas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canvas --version")
  end
end
