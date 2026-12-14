class Hprb < Formula
  desc "Command-line client for the homepage-rb API"
  homepage "https://github.com/jutonz/homepage-rb/tree/main/cli"
  url "https://github.com/jutonz/homepage-rb/releases/download/cli-v0.11.0/hprb-0.11.0-darwin-arm64.tar.gz"
  version "0.11.0"
  sha256 "cc9857afd6abcc48f41cd2098831d93da0694ae9b5fce4786cc4d0744c6d729a"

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
