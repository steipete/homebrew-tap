class Tmuxwatch < Formula
  desc "Live tmux dashboard with Bubble Tea UI"
  homepage "https://github.com/steipete/tmuxwatch"
  version "0.10.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/tmuxwatch/releases/download/v0.10.5/tmuxwatch_0.10.5_darwin_arm64.tar.gz"
      sha256 "5fd2fce6bbb4e73ec0ae7d7935736021e90519a211b4815f120e992edad49f86"
    else
      url "https://github.com/steipete/tmuxwatch/releases/download/v0.10.5/tmuxwatch_0.10.5_darwin_amd64.tar.gz"
      sha256 "7226e291cc8f7ef6c5432093bdb2805666ccb8ec9fe204d431b67b7b1f1b2940"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/tmuxwatch/releases/download/v0.10.5/tmuxwatch_0.10.5_linux_arm64.tar.gz"
      sha256 "63d4e609d0eecb534919f88a44253bbf7c4eadf4e2760dfc949f86c3fc300c45"
    else
      url "https://github.com/steipete/tmuxwatch/releases/download/v0.10.5/tmuxwatch_0.10.5_linux_amd64.tar.gz"
      sha256 "5f41fe345beb3a07fa56207d97a61769cc19749fc50fc02c6b7f83c9fa158e94"
    end
  end

  def install
    bin.install "tmuxwatch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmuxwatch --version")
  end
end
