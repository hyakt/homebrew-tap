require_relative "../lib/github_private_release_download_strategy"

cask "spotrec" do
  version "0.5.0"
  sha256 "cd136ef567c9e71ce623d0075627e2932b3b96077970a6b480f4f890643f29ee"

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
