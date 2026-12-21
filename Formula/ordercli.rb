class Ordercli < Formula
  desc "Multi-provider order CLI (Foodora, Deliveroo)"
  homepage "https://github.com/steipete/ordercli"
  version "0.2.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/ordercli/releases/download/v0.2.5/ordercli_0.2.5_darwin_arm64.tar.gz"
      sha256 "3824c8d9e2053dc1bb43c839c9707455bf98be69def24dfe70173673a9a2d1c4"
    else
      url "https://github.com/steipete/ordercli/releases/download/v0.2.5/ordercli_0.2.5_darwin_amd64.tar.gz"
      sha256 "2e75711555f1a9a577bd14fb6b327726d857ae972d03ac5f867c2246453bdbef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/ordercli/releases/download/v0.2.5/ordercli_0.2.5_linux_arm64.tar.gz"
      sha256 "7f84a5a3fbc60f452e9929456170c9572aa5449de4ee4dae77cd7bb77a64b011"
    else
      url "https://github.com/steipete/ordercli/releases/download/v0.2.5/ordercli_0.2.5_linux_amd64.tar.gz"
      sha256 "7ca74028493a6cb481cf3f9a5beae5e03fb4e236d9bd33857ee376b015a3deac"
    end
  end

  def install
    bin.install "ordercli"
  end

  test do
    assert_match "multi-provider order CLI", shell_output("#{bin}/ordercli --help")
  end
end
