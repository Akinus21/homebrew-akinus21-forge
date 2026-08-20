class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.219/iron-v0.0.219"
  version "0.0.219"
  sha256 "e179ce99203dc9840c934ba7d7254b64b1636703d01b8833c15b11d18756b3fc"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.219"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "271edcaf164df8794bcd2db0ba39e8e06cee779759c961170ef02d0fad29a9d2"
  end

  def install
    bin.install "iron"
  end

  test do
    # Iron has no --version/--help flag (it's a GTK GUI app
    # with no headless CLI mode — running it here would try
    # to open a display and hang in brew's test sandbox), so
    # just verify the binary was installed correctly.
    assert_predicate bin/"iron", :exist?
    assert_predicate bin/"iron", :executable?
  end
end
