cask "counterphase" do
  version "0.1.1,1267"
  sha256 "109661e9b28f8c8989294583f24b73275ba0bc0161bd60774d5efe89d585ad47"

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
