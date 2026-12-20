cask "musicdeck" do
  version "0.10.2"
  sha256 "4a5bd51d6f506d4e83b3b58a40d21741ff4f82d4a27376dde9133498e9b6b412"

  url "https://k386.sub.jp/shared/api/dl.php?app=musicdeck&file=MusicDeck-#{version}.dmg"
  name "MusicDeck"
  desc "Make music from words with a locally installed ACE Music"
  homepage "https://k386.sub.jp/MusicDeck/"

  livecheck do
    url "https://k386.sub.jp/MusicDeck/api/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "MusicDeck.app"

  zap trash: [
    "~/Library/Application Support/MusicDeck",
    "~/Library/Preferences/jp.sub.k386.musicdeck.plist",
  ]
end
