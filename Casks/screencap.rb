cask "screencap" do
  version "0.23.0"
  sha256 "afac129aeafc70f2d459b91e6ab13c16e0ec01f74b0b8036cd0d0b6fa92ee339"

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
