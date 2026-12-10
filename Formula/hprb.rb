class Hprb < Formula
  desc "Command-line client for the homepage-rb API"
  homepage "https://github.com/jutonz/homepage-rb/tree/main/cli"
  url "https://github.com/jutonz/homepage-rb/releases/download/cli-v0.10.0/hprb-0.10.0-darwin-arm64.tar.gz"
  version "0.10.0"
  sha256 "0d3b7768a31caf2b50147be9a0e8d777eb0a1730724634ecb84ccef9b0669cc2"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "hprb"
  end

  test do
    assert_equal "hprb #{version}\n", shell_output("#{bin}/hprb --version")
    assert_equal "hprb: not logged in; run hprb login\n",
      shell_output("#{bin}/hprb whoami 2>&1", 1)
  end
end
