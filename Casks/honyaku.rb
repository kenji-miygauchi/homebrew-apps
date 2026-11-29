cask "honyaku" do
  version "0.4.0"
  sha256 "d3ba7f2e2a1c47cfde119812ee0a66952eb6eeb64be822604e9ec21aff769932"

  url "https://k386.sub.jp/shared/api/dl.php?app=honyaku&file=Honyaku-#{version}.dmg"
  name "Honyaku"
  desc "Menu bar translator for selected text and screen areas"
  homepage "https://k386.sub.jp/Honyaku/"

  livecheck do
    url "https://k386.sub.jp/Honyaku/api/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Honyaku.app"
end
