class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.221/iron-v0.0.221"
  version "0.0.221"
  sha256 "e1b2963a53b25dfa1dc54916f934ba05019e2955881158b2d21cb0b77f015fb8"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.221"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "75f6595e78528305b4eaa8f42b01b0909f422e51fc264131af7582ffe7984920"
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
