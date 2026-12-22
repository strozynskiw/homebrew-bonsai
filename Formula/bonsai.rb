class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.9.2/bonsai-v0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "43da35b34e6f0b7fc9138aaaed1df15994690a40037a8e7bb3ac24bb69e0e12a"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.9.2/bonsai-v0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "a9dc9b41b2187fe34839bf33920a861b2c8b9b871249d5d0e57cde24cbe59494"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.9.2/bonsai-v0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "512b6c055d31744e603935c1d220c8c8c2dd7a1b3abcab6b757a1358f72e7fc8"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.9.2/bonsai-v0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd175467f60942d09d8239b2b8937c82defa8c43db6068422ad7315d498e794a"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
