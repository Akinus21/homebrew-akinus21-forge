class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.69/corten-v0.0.69"
  version "0.0.69"
  sha256 "45990c43a87ae57dd23609edece89d710e7a91927320264a87c7654e3bfb964c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.69"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0a2f1dce8813a6191645616753e888b1d81698c7225fc9526609dc1766e440eb"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
