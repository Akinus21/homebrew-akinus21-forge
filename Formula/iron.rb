class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.211/iron-v0.0.211"
  version "0.0.211"
  sha256 "90789073978c288a5f803b7fd057907a531013ea0f925936144f86a00c7ed792"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.211"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "642148428f47700220699a1ba51415c522cf02f6a077c0ce2b3765cb5d763492"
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
