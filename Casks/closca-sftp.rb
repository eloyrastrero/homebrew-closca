cask "closca-sftp" do
  version "0.1.1"
  sha256 "41bf458eb439802efd3438bde0b3639e5612bf65cd52eb6fd45ab5622a8f7e81"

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
