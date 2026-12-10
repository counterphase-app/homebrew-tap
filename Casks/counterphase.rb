cask "counterphase" do
  version "0.1.2,1403"
  sha256 "fee26b179259cba0d00adf8e31425ca6d1d667a94e008db9e68e9fc02d1c6a8f"

  url "https://github.com/counterphase-app/counterphase/releases/download/v#{version.csv.first}/Counterphase-#{version.csv.first}-#{version.csv.second}.dmg"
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
