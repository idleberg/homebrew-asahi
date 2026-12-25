cask "band-m8" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "5662e1714cc29ee89bb861b81082b29812bc48469e5d87a9ee3a2a4fb4ce0c26",
         intel: "7300cf50611364b2d3556e44d6dd9be59b55f0d3344e496f1252ecc8f201d0cb"

  url "https://github.com/idleberg/band-m8/releases/download/v#{version}/Band-M8_#{version}_#{arch}.dmg"
  name "Band M8"
  desc "Desktop back office for Bandcamp sellers"
  homepage "https://github.com/idleberg/band-m8/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Band M8.app"

  zap trash: [
    "~/Library/Application Support/com.idleberg.band-m8",
    "~/Library/Caches/com.idleberg.band-m8",
    "~/Library/WebKit/com.idleberg.band-m8",
  ]
end
