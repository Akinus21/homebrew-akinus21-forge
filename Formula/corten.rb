class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.163/corten-v0.0.163"
  version "0.0.163"
  sha256 "4565bf6312ab0cbb09a6eaab38e2f59c5669d3fa614b44a5c34979cbd0a3de2c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.163"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0e1d76d090757d1476291465cc24d11cb0c39bf0860c1da81cfe0ef7eacc72c5"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
