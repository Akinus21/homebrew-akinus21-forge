class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.94/corten-v0.0.94"
  version "0.0.94"
  sha256 "a935a3bf7c9aed6b5228fde9e1cce8d724ce6c1e0355f19866b2284cd65dc3a1"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.94"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b57c8b05e93285ff806e67b2ca711427133a9dea628fbd5fc7765f354469f5e1"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
