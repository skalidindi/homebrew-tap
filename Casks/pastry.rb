cask "pastry" do
  version "0.1.0"
  sha256 "fe7beba01ed7d85eb60e920cdcb35070ad24faaac668832c741cab4b389562cb"

  url "https://github.com/skalidindi/pastry/releases/download/v#{version}/Pastry-#{version}.zip"
  name "Pastry"
  desc "Free clipboard manager with a strip of visual cards"
  homepage "https://github.com/skalidindi/pastry"

  depends_on macos: ">= :sonoma"

  app "Pastry.app"
  binary "#{appdir}/Pastry.app/Contents/Helpers/pastry"

  zap trash: [
    "~/Library/Application Support/Pastry",
    "~/Library/Preferences/dev.pastry.Pastry.plist",
  ]
end
