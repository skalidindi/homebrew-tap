cask "pastry" do
  version "0.1.0"
  sha256 "2b24dcd27dc3e11ebc9006d1f9cd4671d979e0e6872976c1b5bd455d336b7923"

  url "https://github.com/skalidindi/pastry/releases/download/v#{version}/Pastry-#{version}.zip"
  name "Pastry"
  desc "Free clipboard manager with a strip of visual cards"
  homepage "https://github.com/skalidindi/pastry"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Pastry.app"
  binary "#{appdir}/Pastry.app/Contents/Helpers/pastry"

  zap trash: [
    "~/Library/Application Support/Pastry",
    "~/Library/Preferences/dev.pastry.Pastry.plist",
  ]
end
