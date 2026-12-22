class Sag < Formula
  desc "Command-line ElevenLabs TTS with mac-style flags"
  homepage "https://github.com/steipete/sag"
  version "0.6.1"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    if Hardware::CPU.arm?
      url "https://github.com/steipete/sag/releases/download/v0.6.1/sag_0.6.1_darwin_arm64.tar.gz"
      sha256 "0516e441743a9541cb6196fe5f916286cb85e5f1b9586cd0d38bbd7bcfa99bc1"
    else
      url "https://github.com/steipete/sag/releases/download/v0.6.1/sag_0.6.1_darwin_amd64.tar.gz"
      sha256 "467930c3b7672fa50255763ac5717a94cf29f644415510e86e2a9c76184fa277"
    end
  end

  on_linux do
    depends_on "patchelf" => :build
    depends_on "alsa-lib"

    if Hardware::CPU.arm?
      url "https://github.com/steipete/sag/releases/download/v0.6.1/sag_0.6.1_linux_arm64.tar.gz"
      sha256 "fa1f861cc84d69d3771aa5cab45244b7791d051653374a7065dc2a9f14ffeabd"
    else
      url "https://github.com/steipete/sag/releases/download/v0.6.1/sag_0.6.1_linux_amd64.tar.gz"
      sha256 "6372292080d9535a70f63db57477f19b31fa7bed6ef725df3898282a1a847ba0"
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
