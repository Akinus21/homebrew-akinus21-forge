class Iron < Formula
  desc "A GTK4 keyboard-driven web browser for BlueAK"
  homepage "https://forge.akinus21.com/akinus/Iron"
  url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.279/iron-v0.0.279.x86_64_linux.tar.gz"
  version "0.0.279"
  sha256 "7515bf959b73b956ceb967351c7e299cbb3668a53d35f9c770eb72e00d93ced6"
  license "MIT"

  bottle do
    root_url "https://forge.akinus21.com/akinus/Iron/releases/download/v0.0.279"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "587c973873326e34102d6e6f0a595ef94114ac5f315132be90e48d75e149d040"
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
