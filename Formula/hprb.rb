class Hprb < Formula
  desc "Command-line client for the homepage-rb API"
  homepage "https://github.com/jutonz/homepage-rb/tree/main/cli"
  url "https://github.com/jutonz/homepage-rb/releases/download/cli-v0.12.1/hprb-0.12.1-darwin-arm64.tar.gz"
  version "0.12.1"
  sha256 "b9178b1bd049a3ca10b150af44eefb77f14b20be2b146d2f1196606262b72dd9"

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
