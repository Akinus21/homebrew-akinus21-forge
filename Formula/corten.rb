class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.124/corten-v0.0.124"
  version "0.0.124"
  sha256 "150b0a738be59a3a8626f07aefa3c11624fe85bd7d9b80cdd617305601b00e42"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.124"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2a60adea6127e88efc9c7cd824c1ba99a7cadac5c10b91bbbfd2b562cf8b6f78"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
