cask "talktomyhand" do
  version "1.4.1"
  sha256 "37a65c69daf4f68e51f0ccc1fafc52957e1fe5e5cca6712827a8a5c7ee32d221"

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
