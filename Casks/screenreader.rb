cask "screenreader" do
  version "1.2.0"
  sha256 "489a10a6bdfc6b5bec5688d53c9d6c14023ec2a2372897d2e7adc3f957f96a70"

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
