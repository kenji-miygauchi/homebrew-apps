cask "screenreader" do
  version "1.0.0"
  sha256 "822ba9f198ad0bae5c9e75afe67df22ae001712302eaa046f9cb2fc99a916a9c"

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
