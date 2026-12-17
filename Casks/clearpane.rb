cask "clearpane" do
  version "0.4.3"
  sha256 "f2bcc8d4f6ca8254ed57bf175838df8b0ace66722999124eb5e90ffbce136f13"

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
