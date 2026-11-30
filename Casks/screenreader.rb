cask "screenreader" do
  version "1.1.0"
  sha256 "068dd85ebc0dca13898b943889aa9466ec7ea8211ee982b8ea05e565dabd9fea"

  url "https://k386.sub.jp/shared/api/dl.php?app=screenreader&file=ScreenReader-#{version}.dmg"
  name "ScreenReader"
  desc "Read aloud the text in a selected area of the screen"
  homepage "https://k386.sub.jp/ScreenReader/"

  livecheck do
    url "https://k386.sub.jp/ScreenReader/api/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ScreenReader.app"

  zap trash: "~/Library/Preferences/jp.sub.k386.screenreader.plist"
end
