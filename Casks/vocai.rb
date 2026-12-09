cask "vocai" do
  version "1.0.32"
  sha256 "e9360ffa1cd1c60c9fce7da7f8963dddee9b39e4ec4f62025fd5ad5c66f59f0e"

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
