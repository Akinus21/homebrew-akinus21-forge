class Akclip < Formula
  desc "Command-line utility"
  homepage "https://forge.akinus21.com/akinus/akclip"
  url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.1.37/akclip-v0.1.37"
  version "0.1.37"
  sha256 "cf89e27c18d8e3f50f391b19ee2640350fa9303c7bc088b6c711c8706da3c556"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.1.37"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0cdd4bcaa1e6b3732f52ca487ffbe534462bf294be1769ea52ff629168b298bd"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "1fc12ff932eaf2310152165b00a338b1ecb756d2db365dfc73a2c0c5d9bd07cc"
  end

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end
