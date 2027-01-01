cask "bonsai-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.14.0"
  sha256 arm:   "d30207bf8ebb17d669f8dc1aebd7f88e25c009698761d9b75a8b0fbf8f409419",
         intel: "b71867b121e1ef926394b150c91694b502d8daa4b707412bcf08b209325bdedc"

  url "https://github.com/strozynskiw/bonsai/releases/download/v#{version}/bonsai-desktop-v#{version}-#{arch}-apple-darwin.dmg"
  name "Bonsai"
  desc "Desktop app for the bonsai coding agent"
  homepage "https://github.com/strozynskiw/bonsai"

  depends_on macos: ">= :ventura"

  app "Bonsai.app"

  zap trash: [
    "~/Library/Application Support/dev.bonsai.desktop",
    "~/Library/Caches/dev.bonsai.desktop",
    "~/Library/WebKit/dev.bonsai.desktop",
  ]
end
