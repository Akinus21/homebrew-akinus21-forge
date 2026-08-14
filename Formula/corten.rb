class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.210/corten-v0.0.210"
  version "0.0.210"
  sha256 "7316a1bb60f075b74e1620ef10641cfca440ef94aa7ebf56f5a9d7a693bd80c4"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.210"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c848c79fe73e31bcf21752877f6646467516ae9cf6943a02fcb4e4213c68b80f"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
