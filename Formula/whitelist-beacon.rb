class WhitelistBeacon < Formula
  desc "Beacon CLI for whitelist.akinus21.com"
  homepage "https://forge.akinus21.com/akinus/punch"
  url "https://forge.akinus21.com/akinus/punch/releases/download/v2353/whitelist-beacon"
  version "2353"
  sha256 "fa63897b02c0c2910557cc3e60be1c3f99c8f716be4fb30355f3bf80d61c2744"
  license "MIT"

  def install
    bin.install "whitelist-beacon"
  end

  test do
    assert_match "whitelist-beacon", shell_output("#{bin}/whitelist-beacon --help")
  end
end
