cask "lithic" do
  version "12.19.26-0449"
  sha256 "600400fe063a27f6e3ed91bc289b76d9453e0e06fbfe4f3b609c4a64d5367f64"

  url "https://github.com/Xyvir/Lithic-UK/releases/download/build-2026.12.19-0449/Lithic_#{version}.dmg"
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
