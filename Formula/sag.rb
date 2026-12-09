class Sag < Formula
  desc "Command-line ElevenLabs TTS with mac-style flags"
  homepage "https://github.com/steipete/sag"
  version "0.5.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    if Hardware::CPU.arm?
      url "https://github.com/steipete/sag/releases/download/v0.5.0/sag_0.5.0_darwin_arm64.tar.gz"
      sha256 "47b14af0fe6ed7eb884cd9f01f203137063292e829ab122698ef4e39d5afba79"
    else
      url "https://github.com/steipete/sag/releases/download/v0.5.0/sag_0.5.0_darwin_amd64.tar.gz"
      sha256 "15547415eed0cd6f200ef0e9596b8336f92dd8d3534cabf14a6df74c1d11c10c"
    end
  end

  on_linux do
    depends_on "patchelf" => :build
    depends_on "alsa-lib"

    if Hardware::CPU.arm?
      url "https://github.com/steipete/sag/releases/download/v0.5.0/sag_0.5.0_linux_arm64.tar.gz"
      sha256 "9267fc8f617a1f44f34d5f5d6341e481663517ee45c2ad905df798c061326abc"
    else
      url "https://github.com/steipete/sag/releases/download/v0.5.0/sag_0.5.0_linux_amd64.tar.gz"
      sha256 "affb0de6b16f065e5ee80cc2f29159d1a5bef071908d8b5473f5e75f4c50fa1e"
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
