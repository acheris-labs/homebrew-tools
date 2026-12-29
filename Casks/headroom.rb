# Rendered by tools/release.sh in the private headroom repository. The DMG is a
# release of this tap, so that brew can download it without a login.
cask "headroom" do
  version "0.5.0"
  sha256 "84c000c4c9c00c6813c19a24806db78143701c73712c007299836e8517f1106d"

  url "https://github.com/acheris-labs/homebrew-tools/releases/download/headroom-v#{version}/Headroom-#{version}.dmg"
  name "Headroom"
  desc "Desktop widget for the usage limits of many Claude accounts"
  homepage "https://github.com/acheris-labs/homebrew-tools"

  depends_on macos: :sonoma

  app "Headroom.app"

  # macOS keeps the old widget process alive when the app is replaced.
  uninstall_preflight_steps do
    terminate_process "HeadroomWidget"
  end

  # An upgrade quits the app, and brew opens it again afterwards.
  uninstall quit: "net.acheris.headroom"

  zap trash: [
    "~/Library/Containers/net.acheris.headroom.widget",
    "~/Library/Group Containers/45V4VU4RQJ.net.acheris.headroom",
    "~/Library/Preferences/net.acheris.headroom.plist",
  ]

  caveats <<~TEXT
    Headroom needs Claude Code, signed in to each account. Open it once to start:
      open -a Headroom
    To add the widget: right-click the desktop, select Edit Widgets, and search
    for Headroom. Click the widget to add accounts and to turn on Open at login.
  TEXT
end
