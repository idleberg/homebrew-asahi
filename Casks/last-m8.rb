cask "last-m8" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "ad4560fa10f07f400f875053342f8cef583d6b3929e6a205406086aec027893f",
         intel: "92ef50a9a25c3d87056dd0a158072bb5baaa67dce16b0cd6fe0ec512dfa096da"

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
