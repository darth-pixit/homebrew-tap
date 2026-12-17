cask "pluks" do
  version "0.13.2"
  sha256 "d4f2fa9b304cc9d70c25f34ed841b4a7347206c14210b76d1042a125dfad3a18"

  url "https://github.com/darth-pixit/pluks-releases/releases/download/v#{version}/Pluks_#{version}_universal.dmg",
      verified: "github.com/darth-pixit/pluks-releases/"
  name "Pluks"
  desc "Select-to-copy clipboard manager with 100% local history and E2EE sync"
  homepage "https://pluks.app/"

  livecheck do
    url "https://github.com/darth-pixit/pluks-releases/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Pluks.app"

  zap trash: [
    "~/Library/Application Support/app.pluks.desktop",
    "~/Library/Caches/app.pluks.desktop",
    "~/Library/Preferences/app.pluks.desktop.plist",
    "~/Library/WebKit/app.pluks.desktop",
  ]

  caveats <<~EOS
    Pluks requires Accessibility and Input Monitoring permissions on first launch
    to automatically copy selected text (passwords and secure fields are skipped).
    Open Pluks from Applications and follow the 10-second guided setup.
  EOS
end
