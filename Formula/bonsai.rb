class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.9.1/bonsai-v0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "7759f1cb54870066b14c2ca49be08adf34d33e59a576e427b22993b93b6a7f98"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.9.1/bonsai-v0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "2abe8da6d6acda7b34406524c745974002964207c83532bf5e90581c10e41867"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.9.1/bonsai-v0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c08b1ac3e2db06a7693fd6b0e9f6869bc07462ecd4832ac0b0a343996a297206"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.9.1/bonsai-v0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0996d7c389e3006269b49f346a6cf5fa30dbea4eefef3515a85307f423ba772a"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
