# frozen_string_literal: true

require "download_strategy"
require "utils/github"

# Downloads an asset of a private GitHub repository's release, given its normal
# `https://github.com/<owner>/<repo>/releases/download/<tag>/<file>` URL.
#
# GitHub answers 404 on that URL for private repositories, so this looks up the
# asset through the API and downloads it with `HOMEBREW_GITHUB_API_TOKEN`.
class PrivateReleaseDownloadStrategy < CurlDownloadStrategy
  URL_PATTERN = %r{\Ahttps://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/([^/]+)\z}

  private

  def resolve_url_basename_time_file_size(url, timeout: nil)
    @resolved_assets ||= {}
    @resolved_assets[url] ||= begin
      owner, repo, tag, filename = url.match(URL_PATTERN)&.captures
      fail_download(url, "Not a GitHub release asset URL.") if filename.nil?

      asset = find_asset(url, owner, repo, tag, filename)
      [asset.fetch("url"), filename, Time.parse(asset.fetch("updated_at")), asset.fetch("size"),
       asset.fetch("content_type"), false]
    end
  end

  def find_asset(url, owner, repo, tag, filename)
    github_token(url)
    release = GitHub.get_release(owner, repo, tag)
    asset = release.fetch("assets").find { |candidate| candidate["name"] == filename }
    asset || fail_download(url, "Release #{tag} has no asset named #{filename}.")
  rescue GitHub::API::HTTPNotFoundError, GitHub::API::AuthenticationFailedError
    fail_download(url, <<~EOS)
      HOMEBREW_GITHUB_API_TOKEN is set but cannot read #{owner}/#{repo}.
      Use a token with read access to that repository's contents.
    EOS
  end

  # curl drops the Authorization header when GitHub redirects to its storage host.
  def _curl_download(resolved_url, to, timeout)
    token = github_token(url)
    curl_download resolved_url, to:, try_partial: @try_partial, timeout:, secrets: [token],
                  header: ["Accept: application/octet-stream", "Authorization: Bearer #{token}"]
  end

  def github_token(url)
    ENV["HOMEBREW_GITHUB_API_TOKEN"].presence || fail_download(url, <<~EOS)
      This formula installs from a private repository and needs a GitHub token.
      Set HOMEBREW_GITHUB_API_TOKEN to a token with read access to it, then retry.
    EOS
  end

  def fail_download(url, message)
    raise CurlDownloadStrategyError.new(url, message)
  end
end
