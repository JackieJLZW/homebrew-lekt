cask "lekt" do
  version "1.9.5"
  sha256 "a6c8dc5c12121fdd9ab2c6aaac214750a71f6b12bd93b3ef4641756da50ebd43"

  url "https://lektpdf.com/download/Lekt_#{version}_aarch64.dmg"
  name "Lekt"
  desc "Offline PDF/UA-1, PDF/UA-2 & WCAG 2.2 accessibility checker and visual remediator"
  homepage "https://lektpdf.com/"

  livecheck do
    url "https://lektpdf.com/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Lekt.app"

  zap trash: [
    "~/Library/Application Support/com.jianlanzhiwei.lekt",
    "~/Library/Caches/com.jianlanzhiwei.lekt",
    "~/Library/Preferences/com.jianlanzhiwei.lekt.plist",
    "~/Library/Saved Application State/com.jianlanzhiwei.lekt.savedState",
  ]
end
