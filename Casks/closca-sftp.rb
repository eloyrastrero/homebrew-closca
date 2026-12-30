cask "closca-sftp" do
  version "0.2.0"
  sha256 "3c76aa3ca39f7a92394a1aee6946b979dda684f7d68603d5fc91c2e5eedeeb6f"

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
