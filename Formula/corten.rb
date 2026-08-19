class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.234/corten-v0.0.234"
  version "0.0.234"
  sha256 "7549edd4f155f128d90367080ffab5f0eab9ac751e120abd21659330b313a385"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.234"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "50b0d003b31353348411b79ae8b83afc9d7cb4363eb851163c0d947f27deb716"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
