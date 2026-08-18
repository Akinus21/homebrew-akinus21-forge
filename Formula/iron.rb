class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.208/iron-v0.0.208"
  version "0.0.208"
  sha256 "91f1165768c89a80dc9c18a860dd0928883c18e51d2a9964ae6187695766f21b"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.208"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b60c14e468ff6007e754a9f3874d12ebbaf56c767b14de10070d6c8a928d2b53"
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
