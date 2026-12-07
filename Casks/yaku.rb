require_relative "../lib/github_private_release_download_strategy"

cask "yaku" do
  version "0.2.0"
  sha256 "6fa05481ede17d8090826646d397693bfe50ae6c790b8d6c5ce3c5a041735756"

  url "https://github.com/hyakt/yaku/releases/download/v#{version}/Yaku-#{version}-macos-arm64.zip",
      using: GitHubPrivateReleaseDownloadStrategy
  name "Yaku"
  desc "On-device pop-up translator powered by PLaMo 3 Translate 2B"
  homepage "https://github.com/hyakt/yaku"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Yaku.app"

  zap trash: [
    "~/Library/Application Support/Yaku",
    "~/Library/Preferences/io.github.hyakt.yaku.plist",
  ]
end
