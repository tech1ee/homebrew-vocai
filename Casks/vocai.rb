cask "vocai" do
  version "1.0.40"
  sha256 "417f9e757dfe6ba07d4f72bbb230b491f310b4f5513d9342328159be21cf56ac"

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
