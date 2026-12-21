class Sag < Formula
  desc "Command-line ElevenLabs TTS with mac-style flags"
  homepage "https://github.com/steipete/sag"
  version "0.6.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    if Hardware::CPU.arm?
      url "https://github.com/steipete/sag/releases/download/v0.6.0/sag_0.6.0_darwin_arm64.tar.gz"
      sha256 "c4dec8fb05739aa18f4f6eb6bc9fce3015b5db95b8090600a0d82444facfb6fd"
    else
      url "https://github.com/steipete/sag/releases/download/v0.6.0/sag_0.6.0_darwin_amd64.tar.gz"
      sha256 "55b1e3b9d8554ba27c08aef8a139e20303e08fda54db31521c0b32dcf3805ec7"
    end
  end

  on_linux do
    depends_on "patchelf" => :build
    depends_on "alsa-lib"

    if Hardware::CPU.arm?
      url "https://github.com/steipete/sag/releases/download/v0.6.0/sag_0.6.0_linux_arm64.tar.gz"
      sha256 "146e263424201171526e188cb9ddca5bef6a67376d1917bd1e14d1a59c8a2726"
    else
      url "https://github.com/steipete/sag/releases/download/v0.6.0/sag_0.6.0_linux_amd64.tar.gz"
      sha256 "a4b634c17b23d8a5d6d905b8142859b5bb49b69951b0c328f0df478893522697"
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
