cask "macmuse" do
  version "0.1.6"
  sha256 "458eb5623a5c49d251153db485a5ea9638c754cbbf2475da6c9cc92b36f9be39"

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
