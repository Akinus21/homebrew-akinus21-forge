class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.223/iron-v0.0.223"
  version "0.0.223"
  sha256 "f6b6fb02917083d6ae938cc2d525bd567a07a3afdbaa18dea13f7493854e101a"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.223"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "da6f4598874107c18517db0d6f0b72928d7d81cb2f43bd2e06a16faf11f16f4c"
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
