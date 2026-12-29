cask "freight-commander" do
  version "1.0.1"
  sha256 "bcb4dce54cb5ef2d51d5040202c9b1dea3478b5f1979bb11170ba48b2b0d1b96"

  url "https://github.com/vlatkod/freight-commander/releases/download/v#{version}/Freight-Commander-#{version}.dmg"
  name "Freight Commander"
  desc "Move files to and from Android devices over USB"
  homepage "https://vlatkod.github.io/freight-commander/"

  depends_on macos: :sonoma

  app "Freight Commander.app"

  zap trash: [
    "~/Library/Application Support/cc.alwayscompile.ferrycommander",
    "~/Library/Preferences/cc.alwayscompile.ferrycommander.plist",
    "~/Library/Saved Application State/cc.alwayscompile.ferrycommander.savedState",
  ]
end
