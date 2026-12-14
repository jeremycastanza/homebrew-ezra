require_relative "../lib/private_release_download_strategy"

class Ezra < Formula
  desc "Deterministic, configurable spec-driven development for AI coding agents"
  homepage "https://github.com/jeremycastanza/homebrew-ezra"
  url "https://github.com/jeremycastanza/ezra-cli/releases/download/v0.1.0-rc.1/ezra-0.1.0-rc.1.tgz",
      using: PrivateReleaseDownloadStrategy
  sha256 "b1298a00b4c3ce7be44f073db515e067f396c40bfbc4670d88f20b13451ca1b7"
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
