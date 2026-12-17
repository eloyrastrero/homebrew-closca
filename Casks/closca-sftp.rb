cask "closca-sftp" do
  version "0.1.0"
  sha256 "5eb775aff6fd98585a2e7718a5042f4bdf5bf296decb1e662174a0e92e8d1a0c"

  url "https://github.com/EloyElFather/closca-sftp/releases/download/v#{version}/closca-sftp-#{version}.dmg"
  name "Closca SFTP"
  desc "Dual-pane SFTP client"
  homepage "https://github.com/EloyElFather/closca-sftp"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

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
