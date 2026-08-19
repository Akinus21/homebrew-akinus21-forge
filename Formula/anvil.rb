class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.66/anvil-v0.0.66"
  version "0.0.66"
  sha256 "f047236537f6117440e99f7a30076807452ea7bdbe86399f1352885ce62a27b9"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.66"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b60c43b4e53c979fbf217bc3a4e03d1584a8dd046fb1f761aa8653508b19d550"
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
