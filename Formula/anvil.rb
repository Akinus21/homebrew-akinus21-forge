class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.80/anvil-v0.0.80"
  version "0.0.80"
  sha256 "fafb46974a29c2343f720f4be91d5aebef6c9a13f17b999173f7d8838cdbcbd2"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.80"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6f4b5b199468a187b00c12154d7ebc6aa67f92ac60017c1d3bb8c6dc2842d419"
    sha256 cellar: :any_skip_relocation, arm64_linux: "ba7fa1ab40a858706c1ef394a4e4c0b3c4ce724fad4b9398c0ba74b2ad7c7687"
  end

  def install
    bin.install "anvil"
  end

  def post_install
    (etc/"anvil").mkpath
    (var/"share/anvil/plugins").mkpath
    (HOMEBREW_PREFIX/"local/bin").mkpath
    ln_sf bin/"anvil", HOMEBREW_PREFIX/"local/bin/anvil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anvil --version")
  end
end
