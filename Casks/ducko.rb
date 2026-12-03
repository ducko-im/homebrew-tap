cask "ducko" do
  version "0.16.0"
  sha256 "b20b1cb49665d3e64daa84618c79014a98d8a2a1b7c7fb13b34a574d7b75fa65"

  url "https://github.com/ducko-im/ducko/releases/download/#{version}/Ducko-#{version}.zip",
      verified: "github.com/ducko-im/ducko/"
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
