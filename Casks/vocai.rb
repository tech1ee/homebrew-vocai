cask "vocai" do
  version "1.0.35"
  sha256 "c390c0e9989cc90ecb5772c2c1251ec96dbee4e2e27095233510f54f9f0119be"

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
