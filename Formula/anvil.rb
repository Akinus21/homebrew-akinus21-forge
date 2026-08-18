class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.61/anvil-v0.0.61"
  version "0.0.61"
  sha256 "42fde51b8508795113559bc4828a000cc1eb28206c6438a5a9c31978fa1f7a8e"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.61"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8199e8d00b31ff4bd6d5468a9e8ede54f1b9a0393ef4837ad05c8009115348c8"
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
