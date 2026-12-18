cask "clearpane" do
  version "0.4.5"
  sha256 "9e9ed7896e565d0f8b5aefe2885da6c92d99f30c675cdc875c08d7afcc8ea074"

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
