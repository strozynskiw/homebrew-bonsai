class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.8.1/bonsai-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "96f9d9748be213ca4d5f540fa30aab8208d08c65deae6340cacd4be60349bf5c"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.8.1/bonsai-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "4ae1bf2f33bf4259377fe104df2fc4395c0af1d97abca79e2818de9b3b121308"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.8.1/bonsai-v0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e2edcd56f5f3af40e9ed56952e3fbe26fee616d026f9f67bcd99ecb1bf8b2e6f"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.8.1/bonsai-v0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5fed2073c5def20e517bfaa6789fc7466e4fa6a3907ca1f8d862a48bf8e63f8f"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
