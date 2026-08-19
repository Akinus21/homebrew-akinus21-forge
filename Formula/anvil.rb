class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.65/anvil-v0.0.65"
  version "0.0.65"
  sha256 "7fb2defd5e480f2c57d5ebeb64b364320794fb7ce61aec69126f8aa858a3701d"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.65"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "fbcd8b6dfe867a418b6910eccd0c2b355abb2ffdc94135b6d810b3c504d3f103"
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
