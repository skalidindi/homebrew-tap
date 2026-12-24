cask "pastry" do
  version "0.2.0"
  sha256 "5f5ed5c3d70870bd1088bb0f4d59c97f483008dd0bd9693f7a85e3a1e97710b2"

  url "https://github.com/skalidindi/pastry/releases/download/v#{version}/Pastry-#{version}.zip"
  name "Pastry"
  desc "Free clipboard manager with a strip of visual cards"
  homepage "https://github.com/skalidindi/pastry"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Pastry.app"
  binary "#{appdir}/Pastry.app/Contents/Helpers/pastry"

  zap trash: [
    "~/Library/Application Support/Pastry",
    "~/Library/Preferences/dev.pastry.Pastry.plist",
  ]
end
