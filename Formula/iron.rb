class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.220/iron-v0.0.220"
  version "0.0.220"
  sha256 "44b7e7d95a0171b5c3ec3638eff5f0854f3316aa92dbfe736fbe0577f3de9c0b"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.220"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "169811cf8ce38d4721bcf92e5001c350a6252979c5efe90e22bf10be8b035229"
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
