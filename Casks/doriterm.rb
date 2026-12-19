cask "doriterm" do
  arch arm: "arm64", intel: "x64"

  version "0.1.105"
  sha256 arm:   "e1e5f69ab94b2eddeca60354cc46b2c4d3e81f90ccb4c9f355fc2972678f7ce9",
         intel: "1034d2ed77d12337092dd6c9b7ccc3f4aaf0a50008b04f2b95d3e46f273b2b56"

  url "https://github.com/sisyphuslabs/doriterm/releases/download/v#{version}/Doriterm-#{version}-#{arch}.dmg"
  name "Doriterm"
  desc "Terminal for the shells and coding agents on all your machines"
  homepage "https://doriterm.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Doriterm.app"

  zap trash: [
    "~/Library/Application Support/doriface",
    "~/Library/Caches/@dorifacedesktop-updater",
    "~/Library/Caches/dev.omo.doriface",
    "~/Library/Caches/dev.omo.doriface.ShipIt",
    "~/Library/HTTPStorages/dev.omo.doriface",
    "~/Library/Preferences/dev.omo.doriface.plist",
    "~/Library/Saved Application State/dev.omo.doriface.savedState",
  ]
end
