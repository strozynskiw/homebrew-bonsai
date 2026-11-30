class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.3/bonsai-v0.7.3-aarch64-apple-darwin.tar.gz"
      sha256 "b18a8cc1da927ebf25f07e78ffd7a92465617e9384d66c066695ce03724e780b"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.3/bonsai-v0.7.3-x86_64-apple-darwin.tar.gz"
      sha256 "afb8068187b304c0a7ab7ba6c2d9d10fae3c15be9c42fd5580e1a29a3dfac37c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.3/bonsai-v0.7.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8afaa5f6f8c885370148e30d5d9170d03e1c38f913ba1aa42ae27e72c24dd2ae"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.3/bonsai-v0.7.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b99dacf5f73b8b51bafba3bcc3a47d1a82f3b6fa776201ef3c0dfd6eb31a8a38"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
