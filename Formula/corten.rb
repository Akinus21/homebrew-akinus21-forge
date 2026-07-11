class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.73/corten-v0.0.73"
  version "0.0.73"
  sha256 "9714eb0d53fe7d77e1a1342ca2168de53d51da944f73196089b6ee710027dca8"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.73"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0d25cdfbcd0f63db7ddae7251e45e2f61dc460eb96f4ecfa42fe2a228d226b7d"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
