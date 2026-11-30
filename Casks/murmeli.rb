cask "murmeli" do
  version "1.0.0"
  sha256 "820e7e3441cd60aa2f615ed0b5b906f16df921525c8427944fb5af0eb3f0cf90"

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
