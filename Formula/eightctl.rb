class Eightctl < Formula
  desc "Control Eight Sleep Pods from the terminal"
  homepage "https://github.com/steipete/eightctl"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/eightctl/releases/download/v0.3.0/eightctl_0.3.0_darwin_arm64.tar.gz"
      sha256 "7b40c7e227ca679f1edd3ec12fa575f0308f7fd666fcf68397eea9a56f4f417a"
    else
      url "https://github.com/steipete/eightctl/releases/download/v0.3.0/eightctl_0.3.0_darwin_amd64.tar.gz"
      sha256 "edfa90efee73bb078f15e0461bcfc6534a6419ea3fef494c7240ed07fe08d026"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/eightctl/releases/download/v0.3.0/eightctl_0.3.0_linux_arm64.tar.gz"
      sha256 "01c56da05c68a167acbf62d4a3b718f1c5b8697b4757332c9a14b690e1ac6ee9"
    else
      url "https://github.com/steipete/eightctl/releases/download/v0.3.0/eightctl_0.3.0_linux_amd64.tar.gz"
      sha256 "bbbca053f3cf95d15946712e676b0873ca3193b99133d2b11167105bcb222388"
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
