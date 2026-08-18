class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.206/iron-v0.0.206"
  version "0.0.206"
  sha256 "4275f764a563be06cdae43e3e972abb92e4f5d09ca0bed89021320628201dc96"
  license "MIT"

  bottle do
    rebuild 1
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.206"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ae4814c262fcd9f25f3f43ddbd149a9a1ac78becfc21d61ee7ef232eae8fc7b1"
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
