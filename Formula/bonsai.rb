class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.4/bonsai-v0.7.4-aarch64-apple-darwin.tar.gz"
      sha256 "2c4b57637e3b10ac6873f86563fe248ac5c2adbc0e9e4c98723b17dec06fdf6e"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.4/bonsai-v0.7.4-x86_64-apple-darwin.tar.gz"
      sha256 "b4c7d573f25fb3cb26d5f7b698c8680572700773428751e7f943143facd6d87d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.4/bonsai-v0.7.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08103deabf1bdb49a8140f68070ebac438b686770525dc83a349784b22bfdd25"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.7.4/bonsai-v0.7.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e63fa52d17273255507c976bc8c02ebecbe21928b0825028d3d0f8d28194a76e"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
