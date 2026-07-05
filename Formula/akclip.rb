class Akclip < Formula
  desc "Command-line utility"
  homepage "https://forge.akinus21.com/akinus/akclip"
  url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.0.96/akclip-v0.0.96"
  version "0.0.96"
  sha256 "bcc13841eb3a309b619059fcad4171f5e5376203bb3321cbba8b9a22e2c0242b"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.0.96"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bcc13841eb3a309b619059fcad4171f5e5376203bb3321cbba8b9a22e2c0242b"
  end

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end