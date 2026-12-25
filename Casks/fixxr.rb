cask "fixxr" do
  version "0.21.36,103"
  sha256 "f464c90a715e4f37368a619d481568cfec8ca1caa4ebd9a7e69f3d300986384a"

  url "https://fixxr.org/FIXXR-#{version.csv.first}.dmg"
  name "FIXXR"
  desc "Endpoint lifecycle intelligence — scan, update, adopt, remove"
  homepage "https://fixxr.org/"

  livecheck do
    url "https://fixxr.org/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :ventura

  app "FIXXR.app"

  zap trash: [
    "~/.fixxr",
    "~/Library/Application Support/FIXXR",
    "~/Library/Caches/FIXXR",
    "~/Library/LaunchAgents/org.fixxr.scan.plist",
    "~/Library/Logs/FIXXR",
  ]
end
