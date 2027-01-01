cask "last-m8" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.1"
  sha256 arm:   "617f53a774af814ca4b2bb80087c030762977cf931ab5f9770e04e392e0a7a5c",
         intel: "bbfe302f29cdb5967958a26d2b6cd83c66e2b7e29190fb4b8293ae8613b3dbf5"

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
