cask "musicdeck" do
  version "0.9.7"
  sha256 "544cef6eab3ec9c8f8c4fc462de59ef69b8d13487058178abc451343866f1820"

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
