cask "quotadesk" do
  version "0.3.1"
  sha256 "16da632b23bc57276dd06e76a7d9fd9cd586621cd84585278abc82dc8c823c58"

  url "https://k386.sub.jp/shared/api/dl.php?app=quotadesk&file=QuotaDesk-#{version}.dmg"
  name "Quota Desk"
  desc "Widget showing remaining Codex, Claude and Antigravity usage limits"
  homepage "https://k386.sub.jp/QuotaDesk/"

  livecheck do
    url "https://k386.sub.jp/QuotaDesk/api/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Quota Desk.app"
end
