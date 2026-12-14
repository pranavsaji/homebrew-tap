cask "talktomyhand" do
  version "1.3.0"
  sha256 "2420c91c8c6d870c4ecd169c181618714441a30a04976c9c0b9d79aa1dac6d86"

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
