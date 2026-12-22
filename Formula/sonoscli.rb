class Sonoscli < Formula
  desc "Control Sonos speakers from the command-line"
  homepage "https://github.com/steipete/sonoscli"
  version "0.4.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.4/sonoscli_0.4.4_darwin_arm64.tar.gz"
      sha256 "75db2241d22e99bc27d036415df293ae2b65c0e24517ba36800be20ee01eeacc"
    else
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.4/sonoscli_0.4.4_darwin_amd64.tar.gz"
      sha256 "60f1f7da551d9f6f4352850f073235d8e015eba4c234ee5213fa25eed4812138"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.4/sonoscli_0.4.4_linux_arm64.tar.gz"
      sha256 "de1f977a7bcb5a40fb72c9e82a3b8daeadb3d7c681f237f0c3f8b1a48f3d267a"
    else
      url "https://github.com/steipete/sonoscli/releases/download/v0.4.4/sonoscli_0.4.4_linux_amd64.tar.gz"
      sha256 "f293fb64ea984b38ee15e9ecca0fcce64a20d961ee11cc1622a856bb5dbc31a1"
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
