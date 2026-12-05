class Spogo < Formula
  desc "Spotify power CLI using web cookies"
  homepage "https://github.com/openclaw/spogo"
  version "0.13.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/spogo/releases/download/v0.13.3/spogo_0.13.3_darwin_arm64.tar.gz"
      sha256 "d6693fca01534b9f0d19c7e20d5dae8b898628275130e160ea83578b3ce3f3e6"
    else
      url "https://github.com/openclaw/spogo/releases/download/v0.13.3/spogo_0.13.3_darwin_amd64.tar.gz"
      sha256 "6f1712cfdcf221509116e4c3a1d38dd54d8538f914536a3020650aea0cef43f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/spogo/releases/download/v0.13.3/spogo_0.13.3_linux_arm64.tar.gz"
      sha256 "84c059ffa0f8ef19379fa9b4e53802d4392d02496632198dc485698d7f6d0fab"
    else
      url "https://github.com/openclaw/spogo/releases/download/v0.13.3/spogo_0.13.3_linux_amd64.tar.gz"
      sha256 "6ef7447c5de6be57b542a8a195eedf01eac158e5e0298d98e3316a7f2d4b7f9c"
    end
  end

  def install
    bin.install "spogo"
  end

  test do
    assert_match "spogo", shell_output("#{bin}/spogo --help")
  end
end
