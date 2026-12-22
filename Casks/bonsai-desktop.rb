cask "bonsai-desktop" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.9.2"
  sha256 arm:   "73ff01ee7346c9a528e125a624e00aed09e97df4e6f6968fdf614e3496d9974a",
         intel: "5fa5a51ce6e4d19d6d27f7eef394661dcf89769a5bb7cd0e69845bb8501cedf6"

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
