class Sonoscli < Formula
  desc "Control Sonos speakers from the command-line"
  homepage "https://github.com/steipete/sonoscli"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.0/sonoscli_0.4.0_darwin_arm64.tar.gz"
      sha256 "a333ee9d40898aee41b06a74d19ee7cc35eb1423945cac4e797be740b0270ea0"
    else
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.0/sonoscli_0.4.0_darwin_amd64.tar.gz"
      sha256 "64c8e2460bad87de4db56bb91924decb6f012634438c15b0add2d88d8b0daa42"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.0/sonoscli_0.4.0_linux_arm64.tar.gz"
      sha256 "b9e59658505506e0dca8c31ce61a0c4b448dde6ea13b312a9f7b82abbe8a85d2"
    else
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.0/sonoscli_0.4.0_linux_amd64.tar.gz"
      sha256 "ff5be49a6c401bb92d52ad1e4e123ad16f4be12ba4981b82fa8864ff2a317c43"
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
