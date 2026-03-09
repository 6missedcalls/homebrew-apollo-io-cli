class Apollo < Formula
  desc "Apollo.io CLI for humans and AI agents"
  homepage "https://github.com/6missedcalls/apollo-io-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/6missedcalls/apollo-io-cli/releases/download/v#{version}/apollo-darwin-arm64.tar.gz"
      sha256 "9386a58d4a6cf89b09f8fb1adfaf9ed59eb7d0cfda5da53e85c8f392be765971"
    else
      url "https://github.com/6missedcalls/apollo-io-cli/releases/download/v#{version}/apollo-darwin-x86_64.tar.gz"
      sha256 "b5480aa6d3661794b588912732d1adb9ea2fd1431c743a3a0add5a2f7c6cb4d1"
    end
  end

  on_linux do
    url "https://github.com/6missedcalls/apollo-io-cli/releases/download/v#{version}/apollo-linux-x86_64.tar.gz"
    sha256 "d83cd579f4a90292dbb84a49fe746e6975111538978d68ab5e29b20765cf6091"
  end

  def install
    bin.install "apollo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/apollo --version")
  end
end
