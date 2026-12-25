cask "pastry" do
  version "0.3.0"
  sha256 "07199b26e14648cb1958ad24f5a92ba057701459744600ddd9965f6e613769d8"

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
