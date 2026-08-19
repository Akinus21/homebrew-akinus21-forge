class Akclip < Formula
  desc "Command-line utility"
  homepage "https://forge.akinus21.com/akinus/akclip"
  url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.1.36/akclip-v0.1.36"
  version "0.1.36"
  sha256 "23e0d4c10461b6d5a2f75c65d4d3f8e6628270df5337c5c2aae5d116ae72287f"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.1.36"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "aba1048d6c02b60810b8857fb77441b26820182cd531beda2eda9e05233ed3f8"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "1fc12ff932eaf2310152165b00a338b1ecb756d2db365dfc73a2c0c5d9bd07cc"
  end

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end
