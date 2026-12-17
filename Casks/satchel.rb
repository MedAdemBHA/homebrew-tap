cask "satchel" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.5"
  sha256 arm:   "6fb8155c96be7c4d655ae9125ee2eee0f538536404ff8aaabcf93901b5307b7f",
         intel: "f485e5eecd47ca63a98085cc226c8682582b5b70d00a9d3c5797f190649340e2"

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
