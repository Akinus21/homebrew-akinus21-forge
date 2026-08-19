class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.216/iron-v0.0.216"
  version "0.0.216"
  sha256 "8bd030c1b1270af6ab3b35e8fcd444f33eff11c6b92cefa6a8648a4f2f49637c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.216"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0721487e5493f864c66e2ea48199d89647fed470b6afcb0f13aefd12d360a562"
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
