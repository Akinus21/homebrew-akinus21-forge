class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.213/iron-v0.0.213"
  version "0.0.213"
  sha256 "181517c432a95a6fe05336e6f00924ecebcadad1ad52e8d2de62bf62bfa8c74f"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.213"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "01434ec9f28cec65e286bc0ef4018a5331d7bb667bdb9409cf8352a2dfd01342"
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
