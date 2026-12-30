cask "macmuse" do
  version "0.1.1"
  sha256 "eee77419ede90ac6f71261d28b302349828f58aabb5a7f16d4dd3cacfe1dd5fe"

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
