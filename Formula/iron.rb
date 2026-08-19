class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.214/iron-v0.0.214"
  version "0.0.214"
  sha256 "cb724cc7073f2fc899afc03412daa9db1958a81085950bfd44c193f95f3816f2"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.214"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "32d5c9f247e8adbd9a42a54810db966afce7a668c043402084ca18b9ca779fb1"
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
