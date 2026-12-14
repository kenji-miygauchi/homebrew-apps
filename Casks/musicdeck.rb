cask "musicdeck" do
  version "0.9.0"
  sha256 "bd07a761256f5dda298d4b08bbac67f46c90987f960a413f8be040713c1b51a9"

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
