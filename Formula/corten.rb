class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.120/corten-v0.0.120"
  version "0.0.120"
  sha256 "60f45bc7c23a2a6bbe21a149bbbad77ccdbfa32cf20f8c2571140eff81eefd18"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.120"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9f505bc86ccf4e429eed54afb9b4ccf0046ac5f76097924df69f7fd4e79df739"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
