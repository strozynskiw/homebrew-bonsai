cask "bonsai-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.10.0"
  sha256 arm:   "4c3d695021c2c07ae9df07cfc4994553bb1d4945bec0fdd51104e79272f80c49",
         intel: "9ee3a3211371ac571a2b53bd9dc5cc1293fba4b62123c0f3b6f91006adba6271"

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
