class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.200/corten-v0.0.200"
  version "0.0.200"
  sha256 "5ddb36d61b52c10ef53ec3494089ffdee46671a4183d2cd6dbfad30ebf638bd7"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.200"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "788ccd55b7f97e2ac80c7da8d96289fbc81fbc59cf6efb43869f6dbec8b80ed4"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
