class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.150/corten-v0.0.150"
  version "0.0.150"
  sha256 "68ce3a7f27c5c2cdafa68b78c3e11a6bf7af149d9faed56ca50654f2e790ce15"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.150"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e083f05d76aac111a2a2636cb69596c504d61a957f978dcfb76e7dea38ab36d4"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
