cask "dent-desktop" do
  version "0.3.0"
  sha256  "8c79495c74145b04c2daf3d7e39dd5aa7743f31b8ee5f40bba6cf2ff65610ded"

  url "https://github.com/idleberg/dent-desktop/releases/download/v#{version}/dent-#{version}-darwin.zip"
  name "Dent"
  desc "Desktop application for dent, the opinionated NSIS code formatter"
  homepage "https://github.com/idleberg/dent-desktop/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Dent.app"

  postflight_steps do
    run "/usr/bin/xattr", args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Dent.app"],
                          writable_paths: ["{{appdir}}/Dent.app"]
  end

  zap trash: [
    "~/Library/Application Support/org.idleberg.dent",
    "~/Library/Caches/org.idleberg.dent",
    "~/Library/WebKit/org.idleberg.dent",
  ]
end
