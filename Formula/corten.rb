class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.184/corten-v0.0.184"
  version "0.0.184"
  sha256 "7bbf7da8b4b6419c24a4a359168bd13f1ad84444907d959d0ae7e9d8d61c514d"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.184"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "86523a4998adb60acad41ff966396f78138bbf1fd89e83c461087e71f05f1984"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
