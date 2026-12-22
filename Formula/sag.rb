class Sag < Formula
  desc "Command-line ElevenLabs TTS with mac-style flags"
  homepage "https://github.com/steipete/sag"
  version "0.6.2"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    if Hardware::CPU.arm?
      url "https://github.com/steipete/sag/releases/download/v0.6.2/sag_0.6.2_darwin_arm64.tar.gz"
      sha256 "63f7cc474913bde1a1720ac778ba35827e6cf493dd50e724890ef439b1747b9f"
    else
      url "https://github.com/steipete/sag/releases/download/v0.6.2/sag_0.6.2_darwin_amd64.tar.gz"
      sha256 "1c24487a0eaffaf411618d3b78aca1d18695ebc6c8a6ae14d4cbfdb2a0cd5cff"
    end
  end

  on_linux do
    depends_on "patchelf" => :build
    depends_on "alsa-lib"

    if Hardware::CPU.arm?
      url "https://github.com/steipete/sag/releases/download/v0.6.2/sag_0.6.2_linux_arm64.tar.gz"
      sha256 "ec690327275010ff1d2ea55524b40841599a1b417374674870dfd28b7a00bdff"
    else
      url "https://github.com/steipete/sag/releases/download/v0.6.2/sag_0.6.2_linux_amd64.tar.gz"
      sha256 "cb36b95f5cd4fb0d1ba11c21f89eecef02b69a88225c26560e430d31a082560b"
    end
  end

  skip_clean "bin/sag"

  def install
    bin.install "sag"
    return unless OS.linux?

    system "patchelf", "--set-rpath", formula_opt_lib("alsa-lib"), bin/"sag"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sag --version")
  end
end
