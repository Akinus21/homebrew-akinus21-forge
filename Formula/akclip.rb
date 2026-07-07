class Akclip < Formula
  desc "Command-line utility"
  homepage "https://forge.akinus21.com/akinus/akclip"
  url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.1.29/akclip-v0.1.29"
  version "0.1.29"
  sha256 "2d6c297b3df7d0652a04c4fc11c55a930bb25ef1d1d28edd12f502e85d1895f2"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.1.29"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "41eebb9bc8e662f61d3a9fff6b2d24d8b3249cf8492f55da2de53c7781abf232"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "1fc12ff932eaf2310152165b00a338b1ecb756d2db365dfc73a2c0c5d9bd07cc"
  end

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end
