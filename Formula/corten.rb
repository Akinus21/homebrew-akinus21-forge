class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.194/corten-v0.0.194"
  version "0.0.194"
  sha256 "345f2b6817cad0a39f5aa467f17071d0910e611b28279e33ac834014114e26ee"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.194"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9c7c8a3606a26739af771ddb844503328c7c5fcb55362da1503b6fc74652c523"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
