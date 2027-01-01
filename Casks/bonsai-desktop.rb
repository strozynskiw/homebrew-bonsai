cask "bonsai-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.13.1"
  sha256 arm:   "fd0f5708acc5cf4f44f68e95582753c088132412399c72c914c1e94ab4093f24",
         intel: "ca6e65ccc63d6550320ad076958935e61d309bae0fd1b2da5e82d511bc7d5c33"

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
