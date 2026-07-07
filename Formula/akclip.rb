class Akclip < Formula
  desc "Command-line utility"
  homepage "https://forge.akinus21.com/akinus/akclip"
  url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.1.30/akclip-v0.1.30"
  version "0.1.30"
  sha256 "2f1e8295871f7f277f5c4987645bf08ae5462542bfc0365eba7e7cf562be4c51"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.1.30"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "73f8afd6e94d8ad8bfffffa40bd2404be11d2fb130fe06e179d60aa85ce91ddf"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "1fc12ff932eaf2310152165b00a338b1ecb756d2db365dfc73a2c0c5d9bd07cc"
  end

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end
