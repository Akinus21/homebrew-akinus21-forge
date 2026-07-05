class Akclip < Formula
  desc "Command-line utility"
  homepage "https://forge.akinus21.com/akinus/akclip"
  url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.0.100/akclip-v0.0.100"
  version "0.0.100"
  sha256 "1947494750089b10a75d3c7ee24554da728c47965755501bbedf066a9a8645e9"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.0.100"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9ec5e73e1f275c1e2b55126b6e471f494bfd05ef5384f5fc3263da6dc26e3ea2"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "6883a6597e80e2f74146da1cee7f812d42b00f688dacbea61a2955af8790c66b"
  end

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end
