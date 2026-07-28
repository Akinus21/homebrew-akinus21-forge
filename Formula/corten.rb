class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.162/corten-v0.0.162"
  version "0.0.162"
  sha256 "f7667de10d52f494d9b71dfdb568b180c62cd8790a146a800a1bcae9619cc3c8"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.162"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "114c56ffca48ecfe8df0494f9c0ceccd9a2c9b9f834cb872609624620e5be2d4"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
