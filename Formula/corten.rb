class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.115/corten-v0.0.115"
  version "0.0.115"
  sha256 "1c07346318c80ad8d5261ba270fa653df8ad19503aaf7deaaf122ac5c31e79c2"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.115"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bfbbe62d6608c9caf99098c75a50684727aed25bdbb11c98e49c87a5de4340bc"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
