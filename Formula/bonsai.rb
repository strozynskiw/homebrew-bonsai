class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.2/bonsai-v0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "32feee0b2d56f8400776ce4f7fd32495c116396b3d862b9f7cad00040b18a6fb"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.2/bonsai-v0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "c56470cce3945109be16404fbb5c7043258b0dbbead597ccd7b311136a57c234"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.2/bonsai-v0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e981185767c90d66a46a86c9819d98d56a9e0a559324ebef6cc8e5a2ca9cb1c"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.2/bonsai-v0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b66d47dcbda47cd0494305220124b66d59a0250ce3dfa45e00a8122573b5eca5"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
