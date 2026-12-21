class Spogo < Formula
  desc "Spotify power CLI using web cookies"
  homepage "https://github.com/openclaw/spogo"
  version "0.13.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/spogo/releases/download/v0.13.4/spogo_0.13.4_darwin_arm64.tar.gz"
      sha256 "2c2b86c41e9cb427adff9198d6953ae1c9c4459ee3a47bb07696fc3415814f0b"
    else
      url "https://github.com/openclaw/spogo/releases/download/v0.13.4/spogo_0.13.4_darwin_amd64.tar.gz"
      sha256 "1178f2e0ddb2cb518869c11117178833584c5bb015d4a8783da04ca398d680dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/spogo/releases/download/v0.13.4/spogo_0.13.4_linux_arm64.tar.gz"
      sha256 "b6c9a7c63ca0b5ef738d5899094e2af5c31d3af48c4978eac63b5fe144827e5a"
    else
      url "https://github.com/openclaw/spogo/releases/download/v0.13.4/spogo_0.13.4_linux_amd64.tar.gz"
      sha256 "0985e35c09484d4e2db154d40aaa7655940479caf5bc7c4d733da033539f72d6"
    end
  end

  def install
    bin.install "spogo"
  end

  test do
    assert_match "spogo", shell_output("#{bin}/spogo --help")
  end
end
