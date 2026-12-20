cask "lithic" do
  version "12.20.26-1817"
  sha256 "ddf4c67efd80c684a045028d9bfe4f60e5197cd681e1b78cbc33ea0cd8189d05"

  url "https://github.com/Xyvir/Lithic-UK/releases/download/build-2026.12.20-1817/Lithic_#{version}.dmg"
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
