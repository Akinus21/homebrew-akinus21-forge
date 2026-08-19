class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.67/anvil-v0.0.67"
  version "0.0.67"
  sha256 "9fed83a02e630270ee89e8b7cc6cda75e326188701e21a48b706ba4582d6f18e"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.67"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4814218b27c7261dfcdf1421a021954a05009c6c9296ed44d0227c6b49e075bb"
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
