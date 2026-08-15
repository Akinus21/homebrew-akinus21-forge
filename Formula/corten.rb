class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.220/corten-v0.0.220"
  version "0.0.220"
  sha256 "4747f1508e2375ff21821c485f0066c006da89b125a1b8565792af94fa26efdd"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.220"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2148bc11a10264a11ad7632a9aff84b2630056cf5dd867de1ce74447fe9dee52"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
