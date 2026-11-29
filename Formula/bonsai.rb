class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.1/bonsai-v0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "d5b56b733b6c769281397bf428d0da535beb7a09cfe820633cfd7c92e12d0b9b"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.1/bonsai-v0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "a377dc8f6989c0fc9e624a2be8a22043590fde119002074ebcb60ab59e6c2ada"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.1/bonsai-v0.7.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e790bd3d84b9b5002a28cfd91aa33f0e7de45be2e3916616191684ec1f7870bc"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.1/bonsai-v0.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf60f39ba4d5a7a5c666432a04b88c11ef55377021f8b149605d312d658a6ad7"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
