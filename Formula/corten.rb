class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.147/corten-v0.0.147"
  version "0.0.147"
  sha256 "a585cc57d6a7f7d20fd7b537473361a49939c7bac5312b2c82dbd7f29249c5e0"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.147"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "528072399b5db33cf3a9ea6950228f7eae3ea177107ff8d52732a35ba1dd10a7"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
