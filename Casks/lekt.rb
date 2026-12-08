cask "lekt" do
  version "1.9.4"
  sha256 "c0a2c9bd0da8c612e6ede85336f88ce20ae789be6f840ce68e1e69a89f3cc8cf"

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
  depends_on macos: ">= :ventura"

  app "Lekt.app"

  zap trash: [
    "~/Library/Application Support/com.jianlanzhiwei.lekt",
    "~/Library/Caches/com.jianlanzhiwei.lekt",
    "~/Library/Preferences/com.jianlanzhiwei.lekt.plist",
    "~/Library/Saved Application State/com.jianlanzhiwei.lekt.savedState",
  ]
end
