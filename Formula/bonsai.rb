class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.13.1/bonsai-v0.13.1-aarch64-apple-darwin.tar.gz"
      sha256 "9678c11edc83545187116b88f4d748d7cfc9182c876b9d21addd7334c187d87e"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.13.1/bonsai-v0.13.1-x86_64-apple-darwin.tar.gz"
      sha256 "4ded1b0eb88a151e5aabe2be94afaef4a3c29115aeba083efa7970e9bf04d52d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.13.1/bonsai-v0.13.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7f18091f02460f079c140e48d6f53bf27d57a7546b8fa600051d13392298e19a"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.13.1/bonsai-v0.13.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "412aa0705435631696d3a2c5a3362b69059738367f53bd92a3221e6fe9724830"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
