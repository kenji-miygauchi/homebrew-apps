cask "touchsync" do
  version "0.4"
  sha256 "e411ca62bbe06ccb5ade476eae87c46f3a245958121311b4f0f75c8ecc480070"

  url "https://k386.sub.jp/shared/api/dl.php?app=touchsync&file=TouchSync-#{version}.dmg"
  name "TouchSync"
  desc "Matches USB touch display input to the screen you touch"
  homepage "https://k386.sub.jp/TouchSync/"

  livecheck do
    url "https://k386.sub.jp/TouchSync/api/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "TouchSync.app"

  zap trash: "~/Library/Preferences/jp.sub.k386.touchsync.plist"
end
