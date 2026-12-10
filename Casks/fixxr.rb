cask "fixxr" do
  version "0.21.20,87"
  sha256 "b88d665582e0ae21bc6d42778f385de7605ae3624a683b0faeeeeba277fe94d0"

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
