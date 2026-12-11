class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.8.0/bonsai-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "bcf83957dce7e36de655576c7ec9b9d3f946b315f7dcc548fc47b25eccdbbf5b"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.8.0/bonsai-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "245bb8e455270235bf0d639c89d10c21a7f3673c7b14c0d0789281cd954e8c9c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.8.0/bonsai-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a02b6b76fa504c81eafb578f96d8666ed773013b6da45ea29cc55855b7338e62"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.8.0/bonsai-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba033624c753c46dbf0ee074dbbab43911220a0e78e7b5deb6695eec2c33b45b"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
