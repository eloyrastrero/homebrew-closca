cask "closca-sftp" do
  version "0.4.0"
  sha256 "311c544fd6407e6ec7979c2e93770d628790155f7083627149bef2591a6b6fd3"

  url "https://github.com/eloyrastrero/closca-sftp/releases/download/v#{version}/closca-sftp-#{version}.dmg"
  name "Closca SFTP"
  desc "Dual-pane SFTP client"
  homepage "https://github.com/eloyrastrero/closca-sftp"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Closca.app"

  zap trash: [
    "~/Library/Application Support/io.github.eloyelfather.sftpclient",
    "~/Library/Preferences/io.github.eloyelfather.sftpclient.plist",
  ]

  caveats <<~EOS
    Closca is not notarized by Apple. The first time, macOS refuses to open it:
    go to System Settings > Privacy & Security and choose Open Anyway.
  EOS
end
