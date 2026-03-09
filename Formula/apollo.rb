class Apollo < Formula
  desc "Apollo.io CLI for humans and AI agents"
  homepage "https://github.com/6missedcalls/apollo-io-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/6missedcalls/apollo-io-cli/releases/download/v#{version}/apollo-darwin-arm64.tar.gz"
      sha256 "PLACEHOLDER"
    else
      url "https://github.com/6missedcalls/apollo-io-cli/releases/download/v#{version}/apollo-darwin-x86_64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    url "https://github.com/6missedcalls/apollo-io-cli/releases/download/v#{version}/apollo-linux-x86_64.tar.gz"
    sha256 "PLACEHOLDER"
  end

  def install
    bin.install "apollo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/apollo --version")
  end
end
