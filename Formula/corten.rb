class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.174/corten-v0.0.174"
  version "0.0.174"
  sha256 "77b91a796422f107c77f2f081778fbf2a389a6dffdf2c44ad968782bf980a330"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.174"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0d071e201c88ad3a6c70ffd6885d143ff229857e7a050012cff5533a9f9a5f01"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
