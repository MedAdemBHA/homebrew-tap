cask "satchel" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.3"
  sha256 arm:   "f50ab71f7162cb2d9994a9b5d4dd779463fc6b8473225a9bb4a98b515f6d56aa",
         intel: "f1767fe99d78a8af1558e6d7622673b98984a2a67d4a751daec111c4e92eb1ef"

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
