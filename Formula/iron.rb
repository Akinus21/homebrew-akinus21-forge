class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.218/iron-v0.0.218"
  version "0.0.218"
  sha256 "b1d4a9e70c079a2f8792356aba946290f51e756f5f8c1df1084137bc7797c967"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.218"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "882b84bf014af0e3103e30c3b48b775e322502230bfe4ceda93d3f762bfb54f6"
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
