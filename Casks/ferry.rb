cask "ferry" do
  version "1.0.0"
  sha256 "3c350e05f8fd692921e482a7c1e66571d95bf7d4684be3896c8b8dde6e1436eb"

  url "https://github.com/vlatkod/ferry-commander/releases/download/v#{version}/Ferry-#{version}.dmg"
  name "Ferry"
  desc "Move files to and from Android devices over USB"
  homepage "https://vlatkod.github.io/ferry-commander/"

  depends_on macos: :sonoma

  app "Ferry.app"

  zap trash: [
    "~/Library/Application Support/cc.alwayscompile.ferrycommander",
    "~/Library/Preferences/cc.alwayscompile.ferrycommander.plist",
    "~/Library/Saved Application State/cc.alwayscompile.ferrycommander.savedState",
  ]
end
