cask "macmuse" do
  version "0.1.0"
  sha256 "9ee2ba0da5b832ad271bddd1a4a5e3f3f155f9437766cbddc9640960aac30b4a"

  url "https://k386.sub.jp/shared/api/dl.php?app=macmuse&file=MacMuse-#{version}.dmg"
  name "MacMuse"
  desc "Unofficial app for talking with your own Muse by voice"
  homepage "https://k386.sub.jp/MacMuse/"

  livecheck do
    url "https://k386.sub.jp/MacMuse/api/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MacMuse.app"

  zap trash: [
    "~/Library/Application Support/MacMuse",
    "~/Library/Preferences/jp.sub.k386.macmuse.plist",
  ]
end
