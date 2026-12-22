class Blucli < Formula
  desc "Play, group, and automate BluOS"
  homepage "https://github.com/steipete/blucli"
  version "0.1.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/blucli/releases/download/v0.1.12/blucli_0.1.12_darwin_arm64.tar.gz"
      sha256 "874e8f06dd9db816c3fa46d644035f273886195a82a48f476095bd3a04c351c8"
    else
      url "https://github.com/steipete/blucli/releases/download/v0.1.12/blucli_0.1.12_darwin_amd64.tar.gz"
      sha256 "d1da7372735d9bcf0564b2d03c96c46db865cb8ae5456de45d68ccdb82b67f25"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/steipete/blucli/releases/download/v0.1.12/blucli_0.1.12_linux_arm64.tar.gz"
      sha256 "5f83a990a02046b9c7229aa2ec970da892b3d1aed93ee5f548f3cc59ae9a85d6"
    else
      url "https://github.com/steipete/blucli/releases/download/v0.1.12/blucli_0.1.12_linux_amd64.tar.gz"
      sha256 "01b4bb595e7605ab74dea6bcd46c27522a0ca8efca2ca593514d617c743b6820"
    end
  end

  def install
    bin.install "blu"
    prefix.install "LICENSE"
    prefix.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blu --version")
  end
end
