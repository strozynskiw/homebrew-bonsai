class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.8.2/bonsai-v0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "45f45f664837000ce8c1539337a3db108147290ec2865a494374ebfb5ff331b8"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.8.2/bonsai-v0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "9a9ab67c7dbcb855858f88f44ad8b1790e7bfadbf7b079d0555ad8b6b6b6f087"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.8.2/bonsai-v0.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0e8424b1824e114323b33ebc67634fc379f5c5d807df31457f141cf6babe4780"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.8.2/bonsai-v0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70ad46791e3b7c0861cf493f73dcbb4cb7be56c36020a78e5f82f2af940e4b86"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
