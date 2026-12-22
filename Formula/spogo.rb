class Spogo < Formula
  desc "Spotify power CLI using web cookies"
  homepage "https://github.com/openclaw/spogo"
  version "0.14.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/spogo/releases/download/v0.14.1/spogo_0.14.1_darwin_arm64.tar.gz"
      sha256 "b510e4212e1ed5b625fdb80d1b00b6e36039118426b87b201c7aa0996de17cdd"
    else
      url "https://github.com/openclaw/spogo/releases/download/v0.14.1/spogo_0.14.1_darwin_amd64.tar.gz"
      sha256 "d31e8e766cce52c5e4ba9e0903637d24be9f0df5b5a96d0d60929e315be63677"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/spogo/releases/download/v0.14.1/spogo_0.14.1_linux_arm64.tar.gz"
      sha256 "87cbe2482a3b5480a3544a67970a5586c1939c31fadf2717d4cdad007a667fbc"
    else
      url "https://github.com/openclaw/spogo/releases/download/v0.14.1/spogo_0.14.1_linux_amd64.tar.gz"
      sha256 "ef74b165d3c7b7040407d923b600087db2fba8855e24a95ddeba094c16e0d21c"
    end
  end

  def install
    bin.install "spogo"
  end

  test do
    assert_match "spogo", shell_output("#{bin}/spogo --help")
  end
end
