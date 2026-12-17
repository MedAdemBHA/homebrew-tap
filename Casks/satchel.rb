cask "satchel" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.6"
  sha256 arm:   "619e5f119195ac9dfcd4d0e51193d7428155f4666d6d17dcb3d8f438c2053aaa",
         intel: "14732639ab36657336ed4e024c2f9cccabb53c5c49de3680fc27fd1a79856012"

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
