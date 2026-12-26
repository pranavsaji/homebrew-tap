cask "talktomyhand" do
  version "1.5.0"
  sha256 "6b12ea7fbe9c46e717cdc14468d4cf1a769fe2ac88651fb045d553433db52edf"

  url "https://github.com/pranavsaji/talktomyhand-releases/releases/download/v#{version}/Talktomyhand-#{version}.dmg"
  name "Talk to My Hand"
  desc "Voice dictation that types clean text at the cursor"
  homepage "https://talktomyhand.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Talktomyhand.app"

  zap trash: [
    "~/Library/Application Support/Talktomyhand",
    "~/Library/Caches/com.pranavsaji.talktomyhand",
    "~/Library/Containers/com.pranavsaji.talktomyhand",
    "~/Library/HTTPStorages/com.pranavsaji.talktomyhand",
    "~/Library/Preferences/com.pranavsaji.talktomyhand.plist",
  ]
end
