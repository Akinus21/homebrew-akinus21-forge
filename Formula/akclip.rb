class Akclip < Formula
  desc "Command-line utility"
  homepage "https://forge.akinus21.com/akinus/akclip"
  url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.0.98/akclip-v0.0.98"
  version "0.0.98"
  sha256 "644086e88e0a4f2a7945af44698f3b3d2f617530ad5c7e9ac6147e7ad2e43d3c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.0.98"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "880fa8e481b0f1cce78b25ef14557448655e1edd21654433425dcd854e009154"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "48ad2d5afbf1ac520c1478cb18335423969df0aa17e923d6563d3559659b2394"
  end

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end