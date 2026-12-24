require_relative "../lib/private_release_download_strategy"

class Ezra < Formula
  desc "Deterministic, configurable spec-driven development for AI coding agents"
  homepage "https://github.com/jeremycastanza/homebrew-ezra"
  url "https://github.com/jeremycastanza/ezra-cli/releases/download/v0.1.0-rc.5/ezra-0.1.0-rc.5.tgz",
      using: PrivateReleaseDownloadStrategy
  sha256 "661f4f453e9f8d2e81103546e4a9d5878b0274937149059fa3e013984140b938"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/ezra"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ezra --version")
  end
end
