class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.232/corten-v0.0.232"
  version "0.0.232"
  sha256 "7e05a34b40e8847219099a5ea261d7e2ef6a42078b60104b0e242f0b7da942c7"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.232"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4ea45e1421a925308104123d0141ef3c93ecf5a083e24b49e3287fc62d6d1a80"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
