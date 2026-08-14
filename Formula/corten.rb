class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.206/corten-v0.0.206"
  version "0.0.206"
  sha256 "614a1b2e750bbf985367458a42eb21f8defbcd7c3ad5b65cc7e81814f81fe60a"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.206"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "82495c1eee75374accf5780e93decd90069218b5c9219d62cc091b5819ac176f"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
