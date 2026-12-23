cask "screencap" do
  version "0.22.0"
  sha256 "9a17af88858469ce097f1cadd6c6704956751644e7391b5cb2cb0a7b62e1a407"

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
