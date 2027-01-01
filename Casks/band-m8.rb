cask "band-m8" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "85ef19fd14782b65f26e618dead751ab0164b383604d521939f76852e8aea002",
         intel: "f73b036466d2d61985685e3362c885f6639b349719cdf13a91fd83ebbfad1090"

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
