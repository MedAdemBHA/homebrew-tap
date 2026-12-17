cask "satchel" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.2"
  sha256 arm:   "f57da7ccf1aa18f2962206f4c98156ec974240298334850b35a5edc6e1885aea",
         intel: "fbaab037c95202fa58250feb833696a746d34a74ae5245417b5ea62167bde9ed"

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
    Satchel is not notarized yet. If macOS says it cannot be opened,
    right-click Satchel in Applications and choose Open, once.
  EOS
end
