cask "counterphase" do
  version "0.1.0,1240"
  sha256 "6a6e15aae6fcb8028c7cc0f8423c53aeea4588af2b0683ad7f683d9d3b01a590"

  url "https://counterphase.app/downloads/Counterphase-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Counterphase"
  desc "Noise cancellation for your mail, feeds, podcasts, calendar and agents"
  homepage "https://counterphase.app/"

  livecheck do
    url "https://counterphase.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Counterphase.app"

  zap trash: [
    "~/Library/Application Scripts/dev.mpuricelli.counterphase",
    "~/Library/Containers/dev.mpuricelli.counterphase",
  ]
end
