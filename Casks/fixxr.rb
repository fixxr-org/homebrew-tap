cask "fixxr" do
  version "0.21.27,94"
  sha256 "2ad02a8f84f9be182c9f0479514d68b7bda9f3bfb62bb3fd63b4689c77c71293"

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
