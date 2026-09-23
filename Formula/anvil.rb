class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "http://10.200.200.4:3000/akinus/anvil/releases/download/v0.0.82/anvil-v0.0.82"
  version "0.0.82"
  sha256 "70bf552d75bd14122a969f82404c3dc8658c7a146d8a480340075322015d8403"
  license "MIT"

  bottle do
    root_url "http://10.200.200.4:3000/akinus/anvil/releases/download/v0.0.82"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6ed1e34a9db21a09dac93d42d4f53513d1f42b8f81020cac93183c6998a9af5e"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "0cb204070937f60ec918e17c330fec4325198be3065c45c9ba95df33a143e0b0"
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
