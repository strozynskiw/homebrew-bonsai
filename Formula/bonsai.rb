class Bonsai < Formula
  desc "TUI coding agent with multiple LLM provider backends"
  homepage "https://github.com/strozynskiw/bonsai"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.13.0/bonsai-v0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "9790fd1313bd8cf8392aac33ce5500bd07cd04b29435c7add519bfbc6600700a"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.13.0/bonsai-v0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "eb28ee90f01151b3cfaa10d701c377f7850ec022a8640047b027e5cfc15c73da"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.13.0/bonsai-v0.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f7f506e0b91bd2b4f0c4e5b1e7f2e8be5926edbcaaade8cc960ce93b58977a4a"
    else
      url "https://github.com/strozynskiw/bonsai/releases/download/v0.13.0/bonsai-v0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "264cd0a19510a6f044639404882fbc1324d1bb8f0936aff16fce4fd7581a66f1"
    end
  end

  def install
    bin.install "bonsai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bonsai --version")
  end
end
