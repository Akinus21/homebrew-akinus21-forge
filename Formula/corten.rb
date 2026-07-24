class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.155/corten-v0.0.155"
  version "0.0.155"
  sha256 "52b104a7878ddd6b49303a779a24a1960bbd82f2f6bb5ffc86a3fde2a50dd648"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.155"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f39f37754ba961626bd158b7d046b61295d0209915b264122f49c3348aec4245"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
