cask "lithic" do
  version "12.10.26-1541"
  sha256 "1ab23befb212f095c694d04a9f66c59b22281b93ff2383f0923d9f683756cdad"

  url "https://github.com/Xyvir/Lithic-UK/releases/download/build-2026.12.10-1541/Lithic_#{version}.dmg"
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
