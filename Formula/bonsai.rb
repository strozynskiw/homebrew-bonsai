class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.10.0/bonsai-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "99c33b851aa798ce303321b208705b9287f8bf6f0b46708987b77e14cedc7a36"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.10.0/bonsai-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "3cd013725081034d3d0c594d7b682913ba7347f3b3f8b1b39811f00a3172f5ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.10.0/bonsai-v0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "00039e9cfd63de52ff784bab3b1b9201a3ee851081bb3f8583962860a3c71217"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.10.0/bonsai-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73eb4e018195a85f52a0c00742404632988ceaede8a063c2841473b7903dd0ea"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
