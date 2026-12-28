require_relative "../lib/private_release_download_strategy"

class Ezra < Formula
  desc "Deterministic, configurable spec-driven development for AI coding agents"
  homepage "https://github.com/jeremycastanza/homebrew-ezra"
  url "https://github.com/jeremycastanza/ezra-cli/releases/download/v0.1.0-rc.8/ezra-0.1.0-rc.8.tgz",
      using: PrivateReleaseDownloadStrategy
  sha256 "94bf794cdc4de2b681b54e0d265ea3195828e977a2b766dbb885a9c1c2c7b079"
  license "MIT"

  depends_on "node"

  # The version is the last release without `ezra completion`.
  def completion?
    version > "0.1.0-rc.5"
  end

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec/"bin/ezra"
    return unless completion?

    generate_completions_from_executable(bin/"ezra", "completion", shells: [:bash, :zsh])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ezra --version")
    return unless completion?

    assert_match "#compdef ezra", shell_output("#{bin}/ezra completion zsh")
    assert_match "complete -F _ezra ezra", shell_output("#{bin}/ezra completion bash")
  end
end
