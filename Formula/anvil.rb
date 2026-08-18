class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.60/anvil-v0.0.60"
  version "0.0.60"
  sha256 "f4ddb0aa7f989ecab180cd7092ebadf525e9ec7568f6c05da0eef80b42923a10"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.60"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1a07e1e1f25c40c8a81ba99e8b76f88bf3f177ff6bc5cbe2e2768fbd3c51d501"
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
