require_relative "../lib/private_release_download_strategy"

class Ezra < Formula
  desc "Deterministic, configurable spec-driven development for AI coding agents"
  homepage "https://github.com/jeremycastanza/homebrew-ezra"
  url "https://github.com/jeremycastanza/ezra-cli/releases/download/v0.1.0-rc.3/ezra-0.1.0-rc.3.tgz",
      using: PrivateReleaseDownloadStrategy
  sha256 "7d0bd4e71a6a85d22de34ed3e2b6cf0b382265dd3aa2cbba3ba0f3307ed1d36e"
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
