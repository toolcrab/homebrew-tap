cask "toolcrab" do
  version "0.1.6"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/toolcrab/toolcrab/releases/download/v#{version}/Toolcrab-#{version}-macos-arm64.dmg",
      verified: "github.com/toolcrab/toolcrab/"
  name "Toolcrab"
  desc "Small everyday tools in the menu bar"
  homepage "https://toolcrab.github.io/toolcrab/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Toolcrab.app"

  uninstall launchctl: "org.toolcrab.Toolcrab",
            quit:      "org.toolcrab.Toolcrab"

  zap trash: [
    "~/Library/Application Support/toolcrab",
    "~/Library/LaunchAgents/org.toolcrab.Toolcrab.plist",
    "~/Library/Preferences/org.toolcrab.Toolcrab.plist",
  ]
end
