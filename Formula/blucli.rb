class Blucli < Formula
  desc "Play, group, and automate BluOS"
  homepage "https://github.com/steipete/blucli"
  version "0.1.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/blucli/releases/download/v0.1.11/blucli_0.1.11_darwin_arm64.tar.gz"
      sha256 "5b10de618f0d3d6a2f5ae2cffea70154c0b4ba15eca0e9d4ceb2fea46a98720c"
    else
      url "https://github.com/steipete/blucli/releases/download/v0.1.11/blucli_0.1.11_darwin_amd64.tar.gz"
      sha256 "237321471efcec4ce327f661235052c39d41a03cf72db05c3808f1cb93f81b54"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/steipete/blucli/releases/download/v0.1.11/blucli_0.1.11_linux_arm64.tar.gz"
      sha256 "55ff256e5bd7b1cc6fc9218f1982ecfe837941416f55ed5d17a473b77787e735"
    else
      url "https://github.com/steipete/blucli/releases/download/v0.1.11/blucli_0.1.11_linux_amd64.tar.gz"
      sha256 "ac33d99a045bbc933318b82582243b0baa3c5bded88a4f2e7079b5665c376a53"
    end
  end

  def install
    bin.install "blu"
    prefix.install "LICENSE"
    prefix.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blu --version")
  end
end
