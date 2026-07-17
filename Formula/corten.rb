class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.138/corten-v0.0.138"
  version "0.0.138"
  sha256 "ac8294ebed4edaf58be869eb4950326e2e6b6fb1ad6e20c5a115833287a48716"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.138"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a5cf9e82bab1addb16757192e6ef6fa36ee6bb075afa497f740f3a9276c4bbf7"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
