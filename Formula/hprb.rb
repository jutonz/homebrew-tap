class Hprb < Formula
  desc "Command-line client for the homepage-rb API"
  homepage "https://github.com/jutonz/homepage-rb/tree/main/cli"
  url "https://github.com/jutonz/homepage-rb/releases/download/cli-v0.13.1/hprb-0.13.1-darwin-arm64.tar.gz"
  version "0.13.1"
  sha256 "180687f5a0f0aebd7ba556b5c285253c011436d20eff59adb36bb5483193592d"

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
