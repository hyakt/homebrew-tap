require_relative "../lib/github_private_release_download_strategy"

cask "spotrec" do
  version "0.4.0"
  sha256 "6f3a721cc3c8d65e5d2a54fb22603d7df56dbd29050ab6089c3aa9f01b82b907"

  url "https://github.com/hyakt/spotrec/releases/download/v#{version}/spotrec-#{version}-arm64.zip",
      using: GitHubPrivateReleaseDownloadStrategy
  name "Spotrec"
  desc "Personal audio utility"
  homepage "https://github.com/hyakt/spotrec"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Spotrec.app"

  zap trash: [
    "~/Library/Logs/spotrec.log",
    "~/Library/Preferences/io.github.hyakt.spotrec.plist",
  ]
end
