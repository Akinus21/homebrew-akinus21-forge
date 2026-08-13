class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.198/corten-v0.0.198"
  version "0.0.198"
  sha256 "045cfa1d1705ba55d250c2f9e47ff36023082f59928ba6bda46333fbe1ff3cea"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.198"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "db350da4a7ac91d71bb7d0fb13dafe837793123bd35a773833febe4d2d47495d"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
