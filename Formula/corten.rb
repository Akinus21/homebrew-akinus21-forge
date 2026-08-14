class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.209/corten-v0.0.209"
  version "0.0.209"
  sha256 "a19769e91684a1c8535e736379b6f4aba7ee559d75d949b64132d32cdd2b470a"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.209"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "38ca2c07d47dc8e5f7037c9b4f31c3bbc39d5fe1b93c5ced9fd5f359a72f600f"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
