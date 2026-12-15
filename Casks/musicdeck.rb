cask "musicdeck" do
  version "0.9.2"
  sha256 "892b3cab5a0ce29c9c81efcd8e6de04f0ae2ab013b9388eb6503e67bfdf94d87"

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
