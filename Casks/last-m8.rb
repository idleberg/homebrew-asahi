cask "last-m8" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "f043ca68d5cdb771032fd7b9d576ce7fb9ca1577262d00a236749afe892bb567",
         intel: "65af4dbc2106912d47ba57fde3362fa699e1e50027a18df9f3e2f86b42efea59"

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
