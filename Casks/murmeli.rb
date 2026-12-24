cask "murmeli" do
  version "1.2.0"
  sha256 "9dc0c79a98f1eb18d81b20fa5f4af8cf2aeba0b7ee8b7c7d4a1410ebaabf0271"

  url "https://github.com/nolvane/murmeli/releases/download/v#{version}/Murmeli-#{version}.dmg"
  name "Murmeli"
  desc "On-device speech-to-text dictation"
  homepage "https://github.com/nolvane/murmeli"

  livecheck do
    url "https://github.com/nolvane/murmeli/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Murmeli.app"

  zap trash: [
    "~/Library/Application Support/Murmeli",
    "~/Library/Caches/io.github.nolvane.murmeli",
    "~/Library/HTTPStorages/io.github.nolvane.murmeli",
    "~/Library/Preferences/io.github.nolvane.murmeli.plist",
  ]
end
