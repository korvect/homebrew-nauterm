cask "nauterm" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.9"
  sha256 arm:   "5bd35bb9d84a741d1ef9bcdf58156335ef3b6a5fa905dec616b15a3d1373c4a0",
         intel: "877ca847f571823e7a1e7442ee62b80503f03eff90764976991947c5c5144692"

  url "https://github.com/korvect/nauterm/releases/download/v#{version}/Nauterm-#{version}-macos-#{arch}.app.zip"
  name "Nauterm"
  desc "Cross-platform terminal and remote access workspace"
  homepage "https://github.com/korvect/nauterm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Nauterm.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-cr", "{{appdir}}/Nauterm.app"]
  end

  zap trash: [
    "~/Library/Caches/com.korvect.nauterm",
    "~/Library/Preferences/com.korvect.nauterm.plist",
    "~/Library/Saved Application State/com.korvect.nauterm.savedState",
  ]
end
