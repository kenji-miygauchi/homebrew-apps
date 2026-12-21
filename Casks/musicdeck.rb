cask "musicdeck" do
  version "0.10.5"
  sha256 "1fc7b09fe2c5aaf66f6f3f8f575ba4cff7c42d3030790f15be29df2b222e8e1c"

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
