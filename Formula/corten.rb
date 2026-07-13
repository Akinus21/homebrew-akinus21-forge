class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.110/corten-v0.0.110"
  version "0.0.110"
  sha256 "2f72c995a54258e08d4b5000bb70b4e3be74346ecfe27b37a59c7197115e124d"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.110"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "23cfbac1a38b93180f369095778bd783e735d6d079311e47abddff38b7269439"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
