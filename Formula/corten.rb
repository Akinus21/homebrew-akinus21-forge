class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.88/corten-v0.0.88"
  version "0.0.88"
  sha256 "87f8d8ca725a175846192e73f692a8b6ebc676eb9c31cadc3e39dce299fd83bc"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.88"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a0727aca1113fbdfac60ff533a10714d6d1107693768e6f95780c84711b2fb67"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
