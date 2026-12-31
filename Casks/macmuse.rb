cask "macmuse" do
  version "0.1.3"
  sha256 "b07fb7b8b2eb621436fd1691ab76a72922d265b93757c008f307577d2803ea04"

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
