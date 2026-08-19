class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.212/iron-v0.0.212"
  version "0.0.212"
  sha256 "3c6a62fd36368fa216ed11dd06811daf3d63e3862b1ac794367ad6edc77f693e"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.212"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b3ac625b6215993540f9f33e7a81ac8e5ba0ca0b61d48fe9411751e17b07669f"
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
