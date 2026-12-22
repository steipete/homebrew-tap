class Ordercli < Formula
  desc "Multi-provider order CLI (Foodora, Deliveroo)"
  homepage "https://github.com/steipete/ordercli"
  version "0.2.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/ordercli/releases/download/v0.2.6/ordercli_0.2.6_darwin_arm64.tar.gz"
      sha256 "e7d8baf850b48e3e131fcaae136ce66fc5a4d6aebde55acf47057fd39c7c55dd"
    else
      url "https://github.com/steipete/ordercli/releases/download/v0.2.6/ordercli_0.2.6_darwin_amd64.tar.gz"
      sha256 "bcae1571abcda559716ab8b93100d04f9fec22ba5db77105e9742573fe64adf3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/ordercli/releases/download/v0.2.6/ordercli_0.2.6_linux_arm64.tar.gz"
      sha256 "08da6bf50d2c230a9c4fa28fc0992082e8d5134ee4a07929025e2cf2eb962736"
    else
      url "https://github.com/steipete/ordercli/releases/download/v0.2.6/ordercli_0.2.6_linux_amd64.tar.gz"
      sha256 "5febd62bf610cfc9325819b7a1cd8cf89f033050376c3c41144e40d7461b2885"
    end
  end

  def install
    bin.install "ordercli"
  end

  test do
    assert_match "multi-provider order CLI", shell_output("#{bin}/ordercli --help")
  end
end
