cask "ducko" do
  version "0.27.0"
  sha256 "a1e7a687d76a2c557004bdeebb9c99e3e986edf3b65cedde2d99480f9dc823e0"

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
