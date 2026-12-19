cask "vocai" do
  version "1.0.34"
  sha256 "d7093490a35521c22df36a591c15703736209f68d9383e8aae37ea412ecc5c12"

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
