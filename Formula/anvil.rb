class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.84/anvil-v0.0.84"
  version "0.0.84"
  sha256 "1875493517384eb5cad5252139bebb2e497512351b064282bac2e787a1772b46"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.84"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c7ca4b446d43d5ff26596a9119c7f1e48b15243879201ae66edad221bc0af1e6"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "a676fe6a05e19f7eb7f245bd95eabf46a433ef1d6e31003c4c7163bfc2a99a46"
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
