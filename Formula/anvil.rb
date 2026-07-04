class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.56/anvil"
  version "0.0.56"
  sha256 "93db5b15ca7676a5fcdd8737d364b745dde684c7d3fa481ec3733a150004045d"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.56"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "38447faddac5827dd54f0cc60c895fe55155720d298772d2fb45f9e8bef76cd1"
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
