cask "touchsync" do
  version "0.5"
  sha256 "745c566d112493ffc1a4da7ac85706630eb0e71ad0cbccda48c4ee422c0f3555"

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
