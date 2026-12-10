cask "vocai" do
  version "1.0.33"
  sha256 "daa563751ed43333691f7b80eb3a7c9b960c4e0c1f9bcc3c76974e51eb36edb1"

  url "https://vocai.net/updates/VocAI-#{version}.dmg"
  name "VocAI"
  desc "Local-first meeting recorder and voice dictation for Apple Silicon"
  homepage "https://vocai.net/"

  livecheck do
    url "https://vocai.net/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Vocai.app"

  zap trash: [
    "~/Library/Application Support/Vocai",
    "~/Library/Preferences/com.vocai.app.plist",
  ]
end
