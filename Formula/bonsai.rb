class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.9.0/bonsai-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "6d8980a3d74deedb08ff8f9fd657d0cd803b29a5ca48603b49c1721abf930776"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.9.0/bonsai-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "0efaa59b80fc460e0a3c8c175a2cdf568f887bbc979082b049d751e70cabb075"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.9.0/bonsai-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9d4c64b190ea2d6f62c28cc4afa3fa7a76e428a51b98c8fa4263c489ae49415"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.9.0/bonsai-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1cd78fb2c3dda354811102d255edb12108438b0edb8f0018ec407c09683a8d0a"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
