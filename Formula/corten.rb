class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.171/corten-v0.0.171"
  version "0.0.171"
  sha256 "da51758c2e4ffc2ef8971a89be122f242a84bbd972c67734a56c478a59db1f52"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.171"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "17724171dcfba8de1e328ce1f1fd726f91cecd5f4b76be4cd2cb7288a049e096"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
