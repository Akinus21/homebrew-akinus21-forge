class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.226/iron-v0.0.226.x86_64_linux.tar.gz"
  version "0.0.226"
  sha256 "d1ab0b554377286062f2ab8d46e12d9260eaa8ba8b539f21b5b72c81a8e02d5e"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.226"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f24b7ba3e768434b3e8ea6ef96a1dfc4f4f8da0120cfed29a0cc7908abc30a03"
  end

  def install
    # CEF loads libcef.so, icudtl.dat, *.pak resources, and
    # locale files from beside the executable, not from any
    # system path — install the entire bundle, not just the
    # binary, or iron will crash on launch missing its runtime.
    bin.install Dir["*"]

    # The iron binary's RPATH includes  (set via
    # patchelf in CI), so the dynamic linker should find
    # libcef.so alongside it. As a fallback for older
    # releases or if patchelf wasn't available, wrap the
    # binary with a script that sets LD_LIBRARY_PATH.
    mv bin/"iron", bin/"iron.bin"
    (bin/"iron").write <<~SH
      #!/bin/bash
      export LD_LIBRARY_PATH="#{bin}:"
      exec "#{bin}/iron.bin" ""
    SH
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
