cask "fixxr" do
  version "0.18.0,61"
  sha256 "a5daf055337a2f506548a70da7862ac67925c587df56fdbaad98ce5e85af4efc"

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
