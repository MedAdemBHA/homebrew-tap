cask "satchel" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.4"
  sha256 arm:   "dbf864866c5346f3d1786c459e1a41e6fcb9b2b1ad1e4e9856e48c7dbb358193",
         intel: "e67687dcd41e7764c1e831f2421a82c92c7f0b2494777b435ef419af2568158a"

  url "https://github.com/MedAdemBHA/satchel/releases/download/v#{version}/Satchel_#{version}_#{arch}.dmg"
  name "Satchel"
  desc "Keyboard-first clipboard history with previews"
  homepage "https://github.com/MedAdemBHA/satchel"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Satchel.app"

  zap trash: [
    "~/Library/Application Support/io.github.MedAdemBHA.Satchel",
    "~/Library/Caches/io.github.MedAdemBHA.Satchel",
  ]

  caveats <<~EOS
    Satchel is not notarized yet. If macOS won't open it the first time, go to
    System Settings > Privacy & Security and click Open Anyway next to Satchel.
  EOS
end
