cask "glyphio" do
  version "1.3.1"
  sha256 "5e94b44413d8761b96a9605860951bf3a9bafe70331e96fc40e9d3b6c1ffdeaa"

  url "https://github.com/openhollow/glyphio/releases/download/v#{version}/Glyphio_#{version}_universal.dmg"
  name "Glyphio"
  desc "Text expansion and screenshot capture that stay on your computer"
  homepage "https://github.com/openhollow/glyphio"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Glyphio.app"

  uninstall quit: "io.glyphio.app"

  # Snippets, capture history and settings. Only `--zap` removes them.
  zap trash: [
    "~/Library/Application Support/Glyphio",
    "~/Library/Logs/Glyphio",
    "~/Library/Preferences/io.glyphio.app.plist",
    "~/Library/Saved Application State/io.glyphio.app.savedState",
  ]

  caveats <<~EOS
    Glyphio is not notarized by Apple, so macOS stops the first launch.
    Open it once, then choose Open Anyway in
    System Settings > Privacy & Security.
  EOS
end
