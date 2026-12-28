class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.11.0/bonsai-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "fc42fec3bf06ee724541fb45b856c9815972f7b30024a17ae7d9b21390addcf0"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.11.0/bonsai-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "c3139b7f56e3070612326aa6b7a39c2e2ffc2cfa1644e73487515096bf81ab86"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.11.0/bonsai-v0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5dae72a2e52d6385b7f83c5d20a354b81c3f6d78f3795b6cdfafda289d6cfbb"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.11.0/bonsai-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7bfcc3619cc7b43b2f5060a2dc58bb908fd1464ab9e34dabfa9b90502e1a5fcc"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
