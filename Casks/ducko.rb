cask "ducko" do
  version "0.19.0"
  sha256 "f19f3a0c7eaf11118ee5f8e83c5faa296c425d350e06ca189964c8aeaddc24d7"

  url "https://github.com/ducko-im/ducko/releases/download/#{version}/Ducko-#{version}.zip"
  name "Ducko"
  desc "XMPP chat client"
  homepage "https://ducko.im/"

  livecheck do
    url "https://raw.githubusercontent.com/ducko-im/ducko/main/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Ducko.app"
  binary "#{appdir}/Ducko.app/Contents/Resources/ducko"

  zap trash: [
    "~/Library/Application Support/Ducko",
    "~/Library/Caches/im.ducko",
    "~/Library/HTTPStorages/im.ducko",
    "~/Library/Preferences/im.ducko.plist",
    "~/Library/Saved Application State/im.ducko.savedState",
  ]
end
