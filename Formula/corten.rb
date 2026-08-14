class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.215/corten-v0.0.215"
  version "0.0.215"
  sha256 "95986add1b3825551a46b984aed9904ebc5f588017b3182a65548266a337ff4d"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.215"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "72c4aeb1b451f2e6426d5cd35c8dcbe33e1785e20292f1712102e393c1851433"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
