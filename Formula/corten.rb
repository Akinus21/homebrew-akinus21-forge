class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.106/corten-v0.0.106"
  version "0.0.106"
  sha256 "bb4b403092ec030cea29a3f857f9b4a8e6f19e79eeb1e2326c4c842a3f38f8f9"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.106"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "831d8c011b524bf4fa0e0873bee35abbba6a4cbdaf796a505121974c4bd37a36"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
