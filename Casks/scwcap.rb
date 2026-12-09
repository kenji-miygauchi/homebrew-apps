cask "scwcap" do
  version "0.1.0"
  sha256 "39aa8f71cba39d014533c863b1a70aae79afc76047aa75637c9e3500d7ccf334"

  url "https://k386.sub.jp/shared/api/dl.php?app=scwcap&file=SCWCap-#{version}.dmg"
  name "SCWCap"
  desc "Save Anker soundcore Work cloud recordings to a local folder"
  homepage "https://k386.sub.jp/SCWCap/"

  livecheck do
    url "https://k386.sub.jp/SCWCap/api/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SCWCap.app"

  zap trash: [
    "~/Library/Application Support/SCWCap",
    "~/Library/Preferences/jp.sub.k386.scwcap.plist",
  ]
end
