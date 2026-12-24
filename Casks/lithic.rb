cask "lithic" do
  version "12.24.26-0224"
  sha256 "1399a14cce1c3e7e0f0c5486364ead7ea97d8c2aecf7629209cc3889cd647974"

  url "https://github.com/Xyvir/Lithic-UK/releases/download/build-2026.12.24-0224/Lithic_#{version}.dmg"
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
