cask "nauterm" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.4"
  sha256 arm:   "8adfa2ddcdcc2635899f0474c2bf8e7beff7569c7ee045ba942392a2f896e628",
         intel: "df4b5a6d69ba977b90fd91134ad681351d90595a527a698191302ff6a5f2508a"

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
