class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.97/corten-v0.0.97"
  version "0.0.97"
  sha256 "a5ddbe22d311062a1caacbf99dd4ee8b3b4f8b4859c50db9557b228cbc98ca0d"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.97"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "26e376955c0d156ca347cf473839c15e5dc09c8fb9ccb3c856d9b821ef3a0300"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
