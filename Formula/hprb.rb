class Hprb < Formula
  desc "Command-line client for the homepage-rb API"
  homepage "https://github.com/jutonz/homepage-rb/tree/main/cli"
  url "https://github.com/jutonz/homepage-rb/releases/download/cli-v0.11.1/hprb-0.11.1-darwin-arm64.tar.gz"
  version "0.11.1"
  sha256 "f94f2d7b466612f103bd8636ff017b8cee4fc24bd3a2bc68855f0d3eb02fd491"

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
