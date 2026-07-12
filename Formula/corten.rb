class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.100/corten-v0.0.100"
  version "0.0.100"
  sha256 "d0df322367cc4c3048de42a41a7bf502d1b2a919cefd19bed092a14a73834bc3"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.100"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "42f07da9fbceb7de97bb48b76c75ba959e2b062ed480685f6edb7808ccf10bd5"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
