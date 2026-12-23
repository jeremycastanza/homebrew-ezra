require_relative "../lib/private_release_download_strategy"

class Ezra < Formula
  desc "Deterministic, configurable spec-driven development for AI coding agents"
  homepage "https://github.com/jeremycastanza/homebrew-ezra"
  url "https://github.com/jeremycastanza/ezra-cli/releases/download/v0.1.0-rc.4/ezra-0.1.0-rc.4.tgz",
      using: PrivateReleaseDownloadStrategy
  sha256 "3ff7f6116528f01616fdd21f42867dd58625bd92638257b3540108853440b818"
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
