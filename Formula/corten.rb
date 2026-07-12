class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.87/corten-v0.0.87"
  version "0.0.87"
  sha256 "0def352403b70c0c6fee92fc7a518b9f59497cab4c2643a3e27f2aef59dcb244"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.87"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3db39bc0ff7e0e4aa08c9986dbd7d028b0057f6f3954fe233c5fb61d1be08be7"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
