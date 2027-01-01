cask "macmuse" do
  version "0.1.5"
  sha256 "78217694e1dcbc080e7dba1e59c9284a8a73fd9c4c041e275cd0f06c62422c88"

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
