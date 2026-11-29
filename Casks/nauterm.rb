cask "nauterm" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "a91233d0879b53104f1b495c54ad054747cfe936a218f9b2ee8099e02dabefd0",
         intel: "88241c693b6ffad2981d3cb60fc45e540335ad443184a2f053926556ce17d85c"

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
