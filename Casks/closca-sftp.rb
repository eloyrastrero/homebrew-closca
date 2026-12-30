cask "closca-sftp" do
  version "0.3.0"
  sha256 "3b62df51c6cc604d38e186912241690d6ef1dce5d6e94f540f2e45bda052e85f"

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
