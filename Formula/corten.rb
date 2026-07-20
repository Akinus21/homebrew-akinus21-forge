class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.148/corten-v0.0.148"
  version "0.0.148"
  sha256 "bb8067c60ca65e6e695788b80d39a0e1b95b0e94843fd6a36c38cf64c79b481d"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.148"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0e6d33e82824c47531a8a696f3bad1e34c55f77d8d689480700f5dce831eea51"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
