class Spogo < Formula
  desc "Spotify power CLI using web cookies"
  homepage "https://github.com/openclaw/spogo"
  version "0.14.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/spogo/releases/download/v0.14.0/spogo_0.14.0_darwin_arm64.tar.gz"
      sha256 "d8f730a2119aed63cca00a4776411c055c2d3af0dce8d6de8fc576997dc36ab9"
    else
      url "https://github.com/openclaw/spogo/releases/download/v0.14.0/spogo_0.14.0_darwin_amd64.tar.gz"
      sha256 "d0576627cdbdad2beab4e40093e09e4dcc5ef673b2d45330ede38bc572f3671f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openclaw/spogo/releases/download/v0.14.0/spogo_0.14.0_linux_arm64.tar.gz"
      sha256 "9bc73362a5b130df1732b3ae04e7f2fe1ff2ef6ae81f185e8af57624fd8e92ab"
    else
      url "https://github.com/openclaw/spogo/releases/download/v0.14.0/spogo_0.14.0_linux_amd64.tar.gz"
      sha256 "18a2f7bda33a9a441f47391713c43760c16c6aba8f9632befb5fda7c0cfd183d"
    end
  end

  def install
    bin.install "spogo"
  end

  test do
    assert_match "spogo", shell_output("#{bin}/spogo --help")
  end
end
