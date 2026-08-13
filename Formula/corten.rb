class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.196/corten-v0.0.196"
  version "0.0.196"
  sha256 "51388a12a5aace7ed8447690893ddea846e1b4184c73a51fef6f194484d36f6c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.196"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2c776c9b7e75f3571d42cd29838f015f005626efb22672b4b3ade6cdcf0f18fc"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
