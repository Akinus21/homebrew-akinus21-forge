class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.64/anvil-v0.0.64"
  version "0.0.64"
  sha256 "d9aeccda7beb05f32e8d53a945b214acbeec19a9dedb8476d5f2916352f334ab"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.64"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2f84c6342f2f19f9496b87a9ad36fdeb7cfc42c1dbc356d4b2fe919c0655d934"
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
