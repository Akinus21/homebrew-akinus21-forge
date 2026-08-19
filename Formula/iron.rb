class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.209/iron-v0.0.209"
  version "0.0.209"
  sha256 "191828ee7bf2a2c0533dcabb18621ba3a97c7591504ce93b4a32780e1361e7f8"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.209"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d5c6808406246cb1b19722ec92fc1ecefbc36d26c52ea52356ce809932ee2013"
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
