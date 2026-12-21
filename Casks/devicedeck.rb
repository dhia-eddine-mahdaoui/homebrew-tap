cask "devicedeck" do
  arch arm: "aarch64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "86611f831e68ba68ad30948b5da38744e581fc3c4eb0ef3f7f3d5750e9e2958a",
         intel: "2a6ef470d8bf079f860391afdcffb50cd3eaae6fee9982f1f6fef852cee60f97"

  url "https://github.com/dhia-eddine-mahdaoui/devicedeck/releases/download/v#{version}/DeviceDeck_#{version}_#{arch}.dmg"
  name "DeviceDeck"
  desc "Test websites as any phone, tablet or computer, side by side"
  homepage "https://github.com/dhia-eddine-mahdaoui/devicedeck"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :catalina"

  app "DeviceDeck.app"

  # The app is not notarized yet; without this macOS reports it as "damaged".
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/DeviceDeck.app"]
  end

  zap trash: [
    "~/Library/Application Support/app.devicedeck.desktop",
    "~/Library/Caches/app.devicedeck.desktop",
    "~/Library/Preferences/app.devicedeck.desktop.plist",
    "~/Library/Saved Application State/app.devicedeck.desktop.savedState",
    "~/Library/WebKit/app.devicedeck.desktop",
  ]
end
