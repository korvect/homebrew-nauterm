cask "nauterm" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.1"
  sha256 arm:   "831507dd4ac37f7765aa981c70e13a0cc7dfd2e4002ed22b4879ba832d56c507",
         intel: "6aca1b5d9ff821581c1592ab6189729aaecb2d60bbe90186c53b52cb41df5f22"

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
