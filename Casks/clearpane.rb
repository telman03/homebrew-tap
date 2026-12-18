cask "clearpane" do
  version "0.4.4"
  sha256 "be24f3a3e813428d2e5acd74ecd346a173cbd1aa746d9535b29dab6154a7878f"

  url "https://getclearpane.app/releases/Clearpane-#{version}.dmg"
  name "Clearpane"
  desc "Plain-English activity monitor: what every process is and if it is safe to quit"
  homepage "https://getclearpane.app/"

  livecheck do
    url "https://getclearpane.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Clearpane.app"
  binary "#{appdir}/Clearpane.app/Contents/Helpers/clearpane"

  zap trash: [
    "~/Library/Application Support/Clearpane",
    "~/Library/Caches/app.getclearpane.Clearpane",
    "~/Library/Group Containers/NYL8U8ZXUV.app.getclearpane.shared",
    "~/Library/HTTPStorages/app.getclearpane.Clearpane",
    "~/Library/Preferences/app.getclearpane.Clearpane.plist",
  ]
end
