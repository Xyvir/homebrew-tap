cask "lithic" do
  version "12.18.26-2054"
  sha256 "a1bc2c1e8d1f4f56c2d7d7c93d1ddb7bf1e041384ad4637d8e45c5a988157da5"

  url "https://github.com/Xyvir/Lithic-UK/releases/download/build-2026.12.18-2054/Lithic_#{version}.dmg"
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
