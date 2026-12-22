class Sag < Formula
  desc "Command-line ElevenLabs TTS with mac-style flags"
  homepage "https://github.com/steipete/sag"
  version "0.7.1"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    if Hardware::CPU.arm?
      url "https://github.com/steipete/sag/releases/download/v0.7.1/sag_0.7.1_darwin_arm64.tar.gz"
      sha256 "9121266a2301743dbb159f2436b0b730787c8a442c6381b89b16a3911ff2fa46"
    else
      url "https://github.com/steipete/sag/releases/download/v0.7.1/sag_0.7.1_darwin_amd64.tar.gz"
      sha256 "e79de482ef535afde74fdbac7cb9c8000dacc0d6c0f2403ebd1a6b12420d30cf"
    end
  end

  on_linux do
    depends_on "patchelf" => :build
    depends_on "alsa-lib"

    if Hardware::CPU.arm?
      url "https://github.com/steipete/sag/releases/download/v0.7.1/sag_0.7.1_linux_arm64.tar.gz"
      sha256 "61dd2218cee0d9a798ed6ad7f9e9c6627cfac47fbc9d654fde829f2347a09210"
    else
      url "https://github.com/steipete/sag/releases/download/v0.7.1/sag_0.7.1_linux_amd64.tar.gz"
      sha256 "6872efa484fbbc64c5afe0f1fc503e985faaf64524e5ddff22c88d973b8ecd9d"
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
