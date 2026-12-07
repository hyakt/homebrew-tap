# frozen_string_literal: true

require "download_strategy"
require "json"
require "net/http"
require "uri"
require "utils/github"

class GitHubPrivateReleaseDownloadStrategy < CurlDownloadStrategy
  @credentials_mutex = Mutex.new

  class << self
    attr_reader :credentials_mutex
  end

  def initialize(url, name, version, **meta)
    super
    pattern = %r{\Ahttps://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/(\S+)\z}
    match = url.match(pattern)
    raise CurlDownloadStrategyError.new(url, "Invalid GitHub release URL") if match.nil?

    _, @owner, @repo, @tag, @filename = *match
  end

  def resolve_url_basename_time_file_size(url, timeout: nil)
    [url, @filename, nil, nil, nil, false]
  end

  private

  def _fetch(url:, resolved_url:, timeout:)
    token = self.class.credentials_mutex.synchronize { GitHub::API.credentials }
    if token.blank?
      raise CurlDownloadStrategyError.new(
        url,
        "GitHub credentials required. Set HOMEBREW_GITHUB_API_TOKEN or run `gh auth login`.",
      )
    end

    uri = URI("https://api.github.com/repos/#{@owner}/#{@repo}/releases/tags/#{@tag}")
    request = Net::HTTP::Get.new(uri)
    request["Accept"] = "application/vnd.github+json"
    request["Authorization"] = "Bearer #{token}"
    request["X-GitHub-Api-Version"] = "2022-11-28"
    request["User-Agent"] = "Homebrew"

    response = Net::HTTP.start(uri.host, uri.port, use_ssl: true) { |http| http.request(request) }
    unless response.is_a?(Net::HTTPSuccess)
      raise CurlDownloadStrategyError.new(
        url,
        "GitHub API request failed (#{response.code}) for #{@owner}/#{@repo}@#{@tag}",
      )
    end

    release = JSON.parse(response.body)
    asset = release.fetch("assets", []).find { |a| a["name"] == @filename }
    if asset.nil?
      raise CurlDownloadStrategyError.new(url, "Release asset #{@filename} not found in #{@owner}/#{@repo}@#{@tag}")
    end

    asset_url = "https://api.github.com/repos/#{@owner}/#{@repo}/releases/assets/#{asset["id"]}"
    curl_download asset_url,
                  to:          temporary_path,
                  try_partial: @try_partial,
                  timeout:,
                  header:      [
                    "Accept: application/octet-stream",
                    "Authorization: Bearer #{token}",
                  ],
                  secrets:     [token]
  end
end
