cask "lithic" do
  version "12.25.26-0256"
  sha256 "6684768156aee7b74be1f16dfea2b68312ff7c17663888c58b73b4167c51de46"

  url "https://github.com/Xyvir/Lithic-UK/releases/download/build-2026.12.25-0256/Lithic_#{version}.dmg"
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
