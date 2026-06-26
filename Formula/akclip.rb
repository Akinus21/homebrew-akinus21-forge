class Akclip < Formula
  desc "Lightweight cross-platform command-line clipboard utility"
  homepage "https://forge.akinus21.com/akinus/akclip"
  url "https://forge.akinus21.com/akinus/akclip/releases/download/v0.0.40/akclip"
  version "0.0.40"
  sha256 "d8bc49bcea2ec8d25f3d52b358cce44c917236af6243f22dd64b54d18347bbd9"
  license "MIT"

  def install
    bin.install "akclip"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/akclip --version")
  end
end
