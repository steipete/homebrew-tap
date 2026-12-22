class Sag < Formula
  desc "Command-line ElevenLabs TTS with mac-style flags"
  homepage "https://github.com/steipete/sag"
  version "0.7.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    if Hardware::CPU.arm?
      url "https://github.com/steipete/sag/releases/download/v0.7.0/sag_0.7.0_darwin_arm64.tar.gz"
      sha256 "60c7f1017ffdd20af21ca961156c2fdc34c989ee83d046000debe3d785dc885d"
    else
      url "https://github.com/steipete/sag/releases/download/v0.7.0/sag_0.7.0_darwin_amd64.tar.gz"
      sha256 "7f06d641bb28683e7d723a64523ad5c1f4a15609b1fc04bd964112ac2af1cef9"
    end
  end

  on_linux do
    depends_on "patchelf" => :build
    depends_on "alsa-lib"

    if Hardware::CPU.arm?
      url "https://github.com/steipete/sag/releases/download/v0.7.0/sag_0.7.0_linux_arm64.tar.gz"
      sha256 "63c07afbe0cc433898bcc0de6080c663eaebe326a9ec28ce8ebf6ce73743d9ca"
    else
      url "https://github.com/steipete/sag/releases/download/v0.7.0/sag_0.7.0_linux_amd64.tar.gz"
      sha256 "667b6bc897a9f7b4f0e8e5c2409048724b5a7655b21319863acb2194b759ccfe"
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
