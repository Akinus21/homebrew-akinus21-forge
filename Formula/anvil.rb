class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.63/anvil-v0.0.63"
  version "0.0.63"
  sha256 "9f4916c81ecee93397b3ca066e7ae7ab1640cef592de8fc14647479e3dede4fb"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.63"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "47faede15295b2ef4e93b72f9cc75214d7a0ca5189ed8eb2881d8a80c0ad1a21"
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
