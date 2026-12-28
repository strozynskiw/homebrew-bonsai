cask "bonsai-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.11.0"
  sha256 arm:   "7f8c9ceb5a5cf7a186ceeb13e2f5bcd61661e36576ccb154bd2f9e0a112bb06d",
         intel: "e4d2c28e92254fb175c1c2f208d38f8af5ede81e2ed1dcf10896b24c3c49a43a"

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
