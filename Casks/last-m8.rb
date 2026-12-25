cask "last-m8" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "c7925ad42880a7ef7a737a49547ed579c437a577dc2151a20e326fca3590fe34",
         intel: "7335efd766a19fd7c7fb22b4fc2fd2c491093dee82d8ee7ba7eac0be0176517f"

  url "https://github.com/idleberg/last-m8/releases/download/v#{version}/Last-M8-v#{version}-#{arch}.zip"
  name "Last M8"
  desc "Menu bar app that scrobbles Apple Music and Spotify to Last.fm"
  homepage "https://github.com/idleberg/last-m8/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Last M8.app"

  zap trash: [
    "~/Library/Application Support/com.idleberg.LastM8",
    "~/Library/Preferences/com.idleberg.LastM8.plist",
  ]
end
