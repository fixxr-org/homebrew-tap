cask "fixxr" do
  version "0.21.29,96"
  sha256 "b12b1ab1e5c3ce7c95a84617be77fb8ea0d5509c075a4437e4bb2f3d96094753"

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
