class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.215/iron-v0.0.215"
  version "0.0.215"
  sha256 "e5c2689272a44e77ca667a16975d8f4422403a12618df37442958e4a0e9e2293"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.215"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "89153312f1209200b8da1bf082d294586ceb5c1fa8ddfe11fbc92246dd699664"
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
