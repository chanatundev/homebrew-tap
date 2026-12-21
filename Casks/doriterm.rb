cask "doriterm" do
  arch arm: "arm64", intel: "x64"

  version "0.1.119"
  sha256 arm:   "f18fa47cdb74d911c70534f23654e163cb4cfe9af487ddac64a3afbbfa075144",
         intel: "1587bb7ea945a4d80c1a3ca9b7641a0bfae1f16d112adc8bd707e7bbb9815bd4"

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
