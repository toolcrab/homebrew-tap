cask "toolcrab" do
  version "0.4.1"
  sha256 "5ae8f14650c4637ca85d14c268468a94459b044a6a6421828b17ba9413da3298"

  url "https://github.com/toolcrab/toolcrab/releases/download/v#{version}/Toolcrab-#{version}-macos-arm64.dmg"
  name "Toolcrab"
  desc "Small everyday tools in the menu bar"
  homepage "https://toolcrab.github.io/toolcrab/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Toolcrab.app"

  uninstall launchctl: "org.toolcrab.Toolcrab",
            quit:      "org.toolcrab.Toolcrab"

  zap trash: [
    "~/Library/Application Support/toolcrab",
    "~/Library/LaunchAgents/org.toolcrab.Toolcrab.plist",
    "~/Library/Preferences/org.toolcrab.Toolcrab.plist",
  ]
end
