class Tmuxwatch < Formula
  desc "Live tmux dashboard with Bubble Tea UI"
  homepage "https://github.com/steipete/tmuxwatch"
  version "0.10.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/tmuxwatch/releases/download/v0.10.4/tmuxwatch_0.10.4_darwin_arm64.tar.gz"
      sha256 "56193afdb2e5b4deaee064aef3126fed87b2ebb41fe1d86132c628e6cdae5964"
    else
      url "https://github.com/steipete/tmuxwatch/releases/download/v0.10.4/tmuxwatch_0.10.4_darwin_amd64.tar.gz"
      sha256 "9eb1cd4e6e2be5057ecfc61ae05e55c37264c35a08044e8311a6553b7d823a47"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/tmuxwatch/releases/download/v0.10.4/tmuxwatch_0.10.4_linux_arm64.tar.gz"
      sha256 "757ca0a42037823613009eeb17e84bcc3a5dbdc4ff96cd9ddcc281e53a828255"
    else
      url "https://github.com/steipete/tmuxwatch/releases/download/v0.10.4/tmuxwatch_0.10.4_linux_amd64.tar.gz"
      sha256 "7350f6e67e646ff68e0bb9d498d7198c7737888ba46b408ae4e609f42977f7e8"
    end
  end

  def install
    bin.install "tmuxwatch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmuxwatch --version")
  end
end
