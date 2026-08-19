class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.217/iron-v0.0.217"
  version "0.0.217"
  sha256 "e72b4226be2b9ffe7749a12c538e71a4e2d2594f77d1a8a6bb7e0c64b862404c"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.217"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "019bc04c5726c4e6fd9383248d73aa01cd4232c1d946da226806637ef754f408"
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
