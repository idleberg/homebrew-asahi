cask "diznfo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.1"
  sha256 arm:   "37bb6f83eb78011aa8306a92421c2d3cdd5b70071eae3116bf688d70773246c1",
         intel: "acd66b027a3a120d0169205fdd4f439bb6308694763fba6d1ea6a678961c8c95"

  url "https://github.com/idleberg/diznfo/releases/download/v#{version}/diznfo-v#{version}-#{arch}.zip"
  name "Diznfo"
  desc "Modern, configurable viewer and Quicklook plugin for NFO/DIZ files"
  homepage "https://github.com/idleberg/diznfo/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Diznfo.app"

  uninstall quit: "com.idleberg.Diznfo"

  zap trash: [
    "~/Library/Application Scripts/com.idleberg.Diznfo.DiznfoExtension",
    "~/Library/Containers/com.idleberg.Diznfo.DiznfoExtension",
    "~/Library/Preferences/com.idleberg.Diznfo.plist",
    "~/Library/Saved Application State/com.idleberg.Diznfo.savedState",
  ]
end
