class WhitelistBeacon < Formula
  desc "Beacon CLI"
  homepage "https://forge.akinus21.com/akinus/punch"
  url "https://forge.akinus21.com/akinus/punch/releases/download/v2377/whitelist-beacon"
  version "2377"
  sha256 "6f8c7409ab9b1b9cc1aead493dd8ba539d976b4b1fa3d8b61cabb971565b13e4"
  license "MIT"

  def install
    bin.install "whitelist-beacon"
  end

  test do
    assert_match "whitelist-beacon", shell_output("#{bin}/whitelist-beacon --help")
  end
end
