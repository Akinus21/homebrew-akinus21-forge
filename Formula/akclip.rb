class Akclip < Formula
  desc "Command-line utility"
  homepage "https://forge.akinus21.com/akinus/akclip"
  url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.0.95/akclip-v0.0.95"
  version "0.0.95"
  sha256 "b03cd898c521b5218a993de3f7b9199682c941ab41683ed20dfa87113e1075bc"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.0.95"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "db677f38-84d8-4ecb-9113-bddf52ed83b8"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "a3f30810-d7a6-400a-adfa-cf48f2a46b36"
  end

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end
