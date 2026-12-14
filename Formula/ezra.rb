require_relative "../lib/private_release_download_strategy"

class Ezra < Formula
  desc "Deterministic, configurable spec-driven development for AI coding agents"
  homepage "https://github.com/jeremycastanza/homebrew-ezra"
  url "https://github.com/jeremycastanza/ezra-cli/releases/download/v0.1.0-rc.2/ezra-0.1.0-rc.2.tgz",
      using: PrivateReleaseDownloadStrategy
  sha256 "83bcc9a8e7a296c76f86322a20dc2db52edb912651a2efd29203d5a60fc98c66"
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
