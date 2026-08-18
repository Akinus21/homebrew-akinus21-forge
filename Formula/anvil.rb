class Anvil < Formula
  desc "Modular CLI tool runner with module registry"
  homepage "https://forge.akinus21.com/akinus/anvil"
  url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.62/anvil-v0.0.62"
  version "0.0.62"
  sha256 "8e97fb816282e7acd74d0f07146eb32b33cd8c09ecb18bf1074d55109a110349"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/anvil/releases/download/v0.0.62"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "44b564836970a49635dc7debe196a1e8f40ee0a29414f466cbec80678bcce7ab"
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
