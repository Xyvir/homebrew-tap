cask "lithic" do
  version "12.18.26-0126"
  sha256 "09a38c434c05a1219f0554ccc69c932da28da3edd2db20e4f30b9ea8699d0a89"

  url "https://github.com/Xyvir/Lithic-UK/releases/download/build-2026.12.18-0126/Lithic_#{version}.dmg"
  name "Lithic"
  desc "Outliner knowledgebase built on TiddlyWiki"
  homepage "https://lithic.uk"

  app "Lithic.app"

  # An upgrade replaces the bundle, so ask the running app to quit first rather than
  # replacing something that is still open. The identifier is the bundle's own.
  uninstall quit: "com.lithic.app"

  # Where an installed copy keeps its own state: the vault of saved logins and the recents
  # sidecar beside it. The zap stanza is what removes it; a plain uninstall leaves it alone.
  zap trash: "~/Library/Application Support/Lithic"
end
