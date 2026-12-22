class Eightctl < Formula
  desc "Control Eight Sleep Pods from the terminal"
  homepage "https://github.com/steipete/eightctl"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/eightctl/releases/download/v0.3.1/eightctl_0.3.1_darwin_arm64.tar.gz"
      sha256 "243105d4477ef9734dfd6154c2a888995416020ff152e06c3030902a6cf1a0b7"
    else
      url "https://github.com/steipete/eightctl/releases/download/v0.3.1/eightctl_0.3.1_darwin_amd64.tar.gz"
      sha256 "7ac39267e8220fe4251bf8c2b6c5f749e425b6d79407db618977a17076e863bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/eightctl/releases/download/v0.3.1/eightctl_0.3.1_linux_arm64.tar.gz"
      sha256 "f5e8782f6177b1f610469b649a355ecdb2af712b3951c66c22c587419100fae3"
    else
      url "https://github.com/steipete/eightctl/releases/download/v0.3.1/eightctl_0.3.1_linux_amd64.tar.gz"
      sha256 "f2a58367b8b3e7a9555fa0456d2edac05f756c8cfbcf68bd3f82a885419207ae"
    end
  end

  def install
    bin.install "eightctl"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/eightctl version").strip
    assert_match "Control your Eight Sleep Pod", shell_output("#{bin}/eightctl --help")
    assert_match "Show device status", shell_output("#{bin}/eightctl status --help")
  end
end
