class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.210/iron-v0.0.210"
  version "0.0.210"
  sha256 "76c690ad4135d60083a54af44594120004abe53dfdedb8addd03a0a7f4589b42"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.210"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "27a4f3b3a46c6d6a7162fb794378595e47d17145f92cb29a26c66bc7ad26dbb5"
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
