class Akclip < Formula
  desc "Command-line utility"
  homepage "https://forge.akinus21.com/akinus/akclip"
  url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.0.99/akclip-v0.0.99"
  version "0.0.99"
  sha256 "21609d465e1ca9e641124cc787f56f8764bce3dc293f1d5b865076ef3e12fa54"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.0.99"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ad70d11e28f3ed94723d04e8c96867f34a004dc97b538077066c5c94c8be52e1"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "9a8c021f77c4dea8b7c139b88f2ad7bc30ecd4ccc6fa940e8be4448d5653f3cf"
  end

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end