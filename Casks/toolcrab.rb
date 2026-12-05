cask "toolcrab" do
  version "0.2.1"
  sha256 "565708024d9c8cdefcc5a12dbb2e2f2cb9e03db96876a2ff1206add3caed5e3e"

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
