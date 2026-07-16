class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.129/corten-v0.0.129"
  version "0.0.129"
  sha256 "9f01cc7706c8a95b550be64ef0ba509dd9c3b209308e06d0aaa4b0b419b21487"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.129"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1e5f6b019cc11d975494232e87ae9cd5a43e4d2b787e5d1ad2b6defe905fb97d"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
