class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.222/iron-v0.0.222"
  version "0.0.222"
  sha256 "3ea71543d6f32026c94c18ab51a755ac9eb31b64d4beba95d5889fa09e211e4d"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.222"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6944264e7d72aacc18a5634fd70614c9b38ee750820a3ec8c9de0e3e25f55348"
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
