class Corten < Formula
  desc "Rust-based file tagging system with a FUSE virtual filesystem, semantic tag taxonomy, and built-in AI auto-tagging."
  homepage "https://forge.akinus21.com/akinus/corten"
  url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.89/corten-v0.0.89"
  version "0.0.89"
  sha256 "46a5e318fd4caf83aa83f9080f49be3f55863440d889be3674daaabd8461c1fc"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/corten/releases/download/v0.0.89"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1609207337359668cabee9dccee9c38fc31b6f89b277113575695e07681030e5"
    sha256 cellar: :any_skip_relocation, arm64_linux: "0000000000000000000000000000000000000000000000000000000000000000"
  end

  def install
    bin.install "corten"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/corten --version")
  end
end
