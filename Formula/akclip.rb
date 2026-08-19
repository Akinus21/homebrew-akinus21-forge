class Akclip < Formula
  desc "Command-line utility"
  homepage "https://forge.akinus21.com/akinus/akclip"
  url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.1.38/akclip-v0.1.38"
  version "0.1.38"
  sha256 "417eb194a295172736594a06c84abd15463575f44f17b5398545e14dc9f45892"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.1.38"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e23cc96886fe0f4cb1f7a0a41c6fd1f54ac39c3960aed32a1c97d7aa87e92777"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "1fc12ff932eaf2310152165b00a338b1ecb756d2db365dfc73a2c0c5d9bd07cc"
  end

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end
