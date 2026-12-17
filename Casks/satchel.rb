cask "satchel" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "88e3f8d7bec442af2fb4374bd20a4bc3bc64742b10cbb3dd010fd1b415b3449e",
         intel: "1791cd896318c4fc0ea1bc82c47706bebf4b763b65e0389532c0cba3be0d0de9"

  url "https://github.com/MedAdemBHA/satchel/releases/download/v#{version}/Satchel_#{version}_#{arch}.dmg"
  name "Satchel"
  desc "Keyboard-first clipboard history with previews"
  homepage "https://github.com/MedAdemBHA/satchel"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :catalina"

  app "Satchel.app"

  # the app is not notarized yet, so let it open without the Gatekeeper prompt
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Satchel.app"]
  end

  zap trash: [
    "~/Library/Application Support/io.github.MedAdemBHA.Satchel",
    "~/Library/Caches/io.github.MedAdemBHA.Satchel",
  ]
end
