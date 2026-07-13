class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.111/corten-v0.0.111"
  version "0.0.111"
  sha256 "240e46b0ec9ad0718a07953e3d8b0e8fd7f0b6cf3727b3164fa1ec5d944c9bba"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.111"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "256b62775111892488e4ef9a5aa6149c535e6c62469465bb8529beec0b7d7a28"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
