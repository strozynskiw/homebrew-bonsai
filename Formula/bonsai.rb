class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.14.0/bonsai-v0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "1e87c2e159b06f471c5bd464de0d6996d32533fc2a89d2ebb268e47f7815b0ff"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.14.0/bonsai-v0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "e2a78b465f04f8003e60f8519b9d61f42514d21ab17037b1da7e4882b5d2764e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.14.0/bonsai-v0.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "610ca5174cda28587d41b8db94d0e2d3578bd6c2bc1ce033fe8d169378f33c54"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.14.0/bonsai-v0.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f1f441f076b3b59980d50491c2d80bba436d84d05c9162844e12372ca22e132"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
