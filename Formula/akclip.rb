class Akclip < Formula
  desc "Command-line utility"
  homepage "https://forge.akinus21.com/akinus/akclip"
  url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.1.32/akclip-v0.1.32"
  version "0.1.32"
  sha256 "d2de05a33310d9a3e6c8d71f28659749a0f668e17ab3f5e636b87a8efbc4c1fe"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.1.32"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "aafb55b68590eec39af65b95190fb4e06a88746f864ae054ffb99fd7bfc243bc"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "1fc12ff932eaf2310152165b00a338b1ecb756d2db365dfc73a2c0c5d9bd07cc"
  end

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end
