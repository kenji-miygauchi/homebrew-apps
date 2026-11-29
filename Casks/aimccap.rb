cask "aimccap" do
  version "0.4.0"
  sha256 "5ef03fb94ba0846e7e5c3a53942de9b422d0669bfaafe8364b82610ea26a5523"

  url "https://k386.sub.jp/shared/api/dl.php?app=aimccap&file=AIMCCap-#{version}.dmg"
  name "AIMCCap"
  desc "Save SwitchBot AI MindClip cloud recordings to a local folder"
  homepage "https://k386.sub.jp/AIMCCap/"

  livecheck do
    url "https://k386.sub.jp/AIMCCap/api/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AIMCCap.app"

  zap trash: [
    "~/Library/Application Support/AIMCCap",
    "~/Library/Preferences/jp.sub.k386.aimccap.plist",
  ]
end
