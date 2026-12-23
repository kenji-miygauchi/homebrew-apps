cask "screencap" do
  version "0.19.0"
  sha256 "54af56e4c917fbb2859f7dbd6947fa56e4dedd9d86401cab0bbe34d8878da24f"

  url "https://k386.sub.jp/shared/api/dl.php?app=screencap&file=ScreenCap-#{version}.dmg"
  name "ScreenCap"
  desc "Screen recorder that zooms in on clicks and exports MP4"
  homepage "https://k386.sub.jp/ScreenCap/"

  livecheck do
    url "https://k386.sub.jp/ScreenCap/api/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "ScreenCap.app"

  zap trash: [
    "~/Library/Application Support/ScreenCap",
    "~/Library/Preferences/jp.sub.k386.screencap.plist",
  ]
end
