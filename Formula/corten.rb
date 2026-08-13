class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.189/corten-v0.0.189"
  version "0.0.189"
  sha256 "b154219f429a3854c956c4a86b029defcad532329460c24e9ebfb08e4982e7ae"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.189"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "52ffef67c483dc9bca9851ad90f379915cca859515aa692cfb0bf31bdd4ecb20"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
