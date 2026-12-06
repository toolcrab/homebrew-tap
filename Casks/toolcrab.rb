cask "toolcrab" do
  version "0.2.2"
  sha256 "4770eb190684ddcfead07aafa192ed5e52b19ffce87a500b6f09d88855e2e602"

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
