class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.186/corten-v0.0.186"
  version "0.0.186"
  sha256 "26563a42d06af94433ea2bbcaefae35369c2a2f172914f6ed55fb50e16320b40"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.186"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3ba2f82d352f2434702041e5454531e9f2922abf6fbef855c66d078948b7bd15"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
