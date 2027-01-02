cask "touchsync" do
  version "0.6"
  sha256 "1b80b33b6a0bd5471611298ad5ea8789979971860dee21d9d47176e5845d8e26"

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
