class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.112/corten-v0.0.112"
  version "0.0.112"
  sha256 "d07b957ee4c0cd6ca82c212eb3fea2c38c9d1091109d85df109f45514c5ecad0"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.112"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "60d5cf5f5cae40d1667878557a8ecc5a42c95734cb668c7ea8dbb6337e24fd83"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
