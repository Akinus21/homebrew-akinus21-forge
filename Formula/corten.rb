class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.157/corten-v0.0.157"
  version "0.0.157"
  sha256 "92d3f547757d3df13997ca6a101179b1e788bfa6970b75a3a7d7281ce0624c13"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.157"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b428e2982cfabf92784fea49f545a425450f37bfaadd59e3ec07232dab9775b4"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
