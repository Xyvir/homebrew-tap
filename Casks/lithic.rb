cask "lithic" do
  version "12.21.26-2019"
  sha256 "7c421badcdad32ab17f4f61ba95626b5e95ac6055316c3eb0f72b3b804355018"

  url "https://github.com/Xyvir/Lithic-UK/releases/download/build-2026.12.21-2019/Lithic_#{version}.dmg"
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
