cask "lithic" do
  version "12.18.26-1732"
  sha256 "2f93a1ce50eb4d78c4463ff5bb533ff60f58686025a46719b8c2d6e6d9d889fe"

  url "https://github.com/Xyvir/Lithic-UK/releases/download/build-2026.12.18-1732/Lithic_#{version}.dmg"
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
