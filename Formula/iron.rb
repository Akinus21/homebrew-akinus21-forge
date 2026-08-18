class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.207/iron-v0.0.207"
  version "0.0.207"
  sha256 "05bad2b8ce4285cbf4a260e875bf2ce1895e6f61bd2ef716876db723fe3163ae"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.207"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3c3ccb922e48a809936ad4ad1b2f7b5a7ca37fcfc58831aab95dda3e10a87e9b"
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
