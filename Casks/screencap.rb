cask "screencap" do
  version "0.21.0"
  sha256 "6f1be4c895bb290d669396d305069230d15c37dde05107b19c8b2ae9a9a023c7"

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
