class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.90/corten-v0.0.90"
  version "0.0.90"
  sha256 "7567dc7c3ce19f6c7f27928e73af447309a96a28dc513f496c9058e7d0f1eab5"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.90"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6aa6e5f10cf8b1e2fc6ee7ac9c3ba49139ceaf4cd46c3199646d0c0dadec14e8"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
