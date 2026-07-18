class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.141/corten-v0.0.141"
  version "0.0.141"
  sha256 "275c9d438734e44f32c23cc920800ee3dbd01fad216dcc28ad60b1e5280d6c08"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.141"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bc4c743848a490292859e6a2a82a8fc2cd029039e3816b39c8efec6625deb618"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
