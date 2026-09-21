class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.74/anvil-v0.0.74"
  version "0.0.74"
  sha256 "bed43d9c47d1016250fe1681d6a6389529070cebb57759d352c2318b27a54513"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.74"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d2effb149847b882a7c114f7abb5ea1e5279ce1453e112aa7cab5304d313e142"
    sha256 cellar: :any_skip_relocation, arm64_linux: "ba7fa1ab40a858706c1ef394a4e4c0b3c4ce724fad4b9398c0ba74b2ad7c7687"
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
