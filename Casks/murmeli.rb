cask "murmeli" do
  version "1.1.0"
  sha256 "3e7487700f9658d4056343f6bbc1ada75b7663c8b1d4a2e6c35ebcb6c5e744d7"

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
