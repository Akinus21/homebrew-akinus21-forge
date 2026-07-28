class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.161/corten-v0.0.161"
  version "0.0.161"
  sha256 "54e7fea5575da7445d86a98e54e8fb66368ce2127d614ac708818ecc131a263a"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.161"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8b7a7dace15257661c48e9e9471587565622ac6f42ddff394af7634cacced726"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
