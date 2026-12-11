require_relative "../lib/github_private_release_download_strategy"

cask "spotrec" do
  version "0.5.1"
  sha256 "24950f40445651de23d73c24a6bd811a019082c47da7a97394455f7b096e7418"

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
