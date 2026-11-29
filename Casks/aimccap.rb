cask "aimccap" do
  version "0.5.0"
  sha256 "c25833d2d447ae2d950998c213674a990b0bbf36e4814f6b3d01af1980bfbabc"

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
