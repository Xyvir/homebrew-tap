cask "lithic" do
  version "12.14.26-0329"
  sha256 "608b4593dc4eecf2da72ae4dc3cf7fe505e6748373a22a74234258503d365ba7"

  url "https://github.com/Xyvir/Lithic-UK/releases/download/build-2026.12.14-0329/Lithic_#{version}.dmg"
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
