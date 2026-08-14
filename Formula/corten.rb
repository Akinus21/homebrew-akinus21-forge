class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.208/corten-v0.0.208"
  version "0.0.208"
  sha256 "076a60c2d8882a5fb9ff75cba09bf350adf24a2948bf435cd0fe520bcb56bb67"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.208"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6420656df79911682b516bb16ed66de6fc6efc4f9727713a5c61ddb5fc38031e"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
