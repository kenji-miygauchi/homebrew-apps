cask "claudeck" do
  version "2.0.5"
  sha256 "eaf3f621b5f653b8aec19a24fb68c5e0ef4bbf4ebbb8c54a357d051eb04efbc3"

  url "https://k386.sub.jp/shared/api/dl.php?app=claudeck&file=ClauDeck-#{version}.dmg"
  name "ClauDeck"
  desc "Approve Claude Code and Codex requests with Stream Deck keys"
  homepage "https://k386.sub.jp/ClauDeck/"

  livecheck do
    url "https://k386.sub.jp/ClauDeck/api/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "ClauDeck.app"
end
