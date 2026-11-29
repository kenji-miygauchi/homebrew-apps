cask "mouse-halo" do
  version "0.3.0"
  sha256 "bc16e48ec23906a82e2b8792be48379ecfb50bd1239d1c47182f3b2ef08676d3"

  url "https://k386.sub.jp/shared/api/dl.php?app=mousehalo&file=Mouse-Halo-#{version}.dmg"
  name "Mouse Halo"
  desc "Draws a glowing ring around the mouse pointer"
  homepage "https://k386.sub.jp/MouseHalo/"

  livecheck do
    url "https://k386.sub.jp/MouseHalo/api/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Mouse Halo.app"
end
