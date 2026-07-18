class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.140/corten-v0.0.140"
  version "0.0.140"
  sha256 "ef298a138cc8f591d957ae58acb462d9b4436e742f2d6d94d3dfc896bcad5680"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.140"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0ac17a29ba9c68a8faac445a87eca13dde5f3f16dc54f9c05761b0d8fbeffc66"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
