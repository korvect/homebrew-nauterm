cask "nauterm" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.7"
  sha256 arm:   "334d0387463d2db1738b9b990c997c8051e18e75a52aa8b5284fd6ac3e303959",
         intel: "c705ebb2ec9bb3edd8fb137e37f921fed588c97d74ed6d37072ac5e3e94538c1"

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
