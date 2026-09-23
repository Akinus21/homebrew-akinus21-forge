class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.83/anvil-v0.0.83"
  version "0.0.83"
  sha256 "2f74b4a810c6325dcd961f1f6dd46c72fcdb9890924058ed8b014f2fae2727e4"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.83"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "fbdfe471d06e050ee3b0d105db9887afe22a3e40108bb6f0406994faf82ccde9"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "628a1aaf51788421f2e1fe8e4e6bf8ebcb251d163e9dd617007cedab94b46dd9"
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
