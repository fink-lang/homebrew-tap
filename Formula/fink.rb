class Fink < Formula
  desc "ƒink — a functional programming language and compiler toolchain"
  homepage "https://github.com/fink-lang/fink"
  version "0.95.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.95.0/fink-0.95.0-aarch64-apple-darwin.tar.gz"
      sha256 "57043c68c656b14b078737822e572fd4f890675546684db845adf6e7fba52635"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.95.0/fink-0.95.0-x86_64-apple-darwin.tar.gz"
      sha256 "deb615384c97499c1130de11a3764d32878dfccb1821c7cbde0425139e576514"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.95.0/fink-0.95.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "019c59ec0268e2d49697bd1285610bb5e454819dbd3923297c0d3d758817fcf7"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.95.0/fink-0.95.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c9ac18ace309b01cbfa2004d354c288f30be9c673b175a58dad56f697e91bdca"
    end
  end

  def install
    # The tarball layout is:
    #   fink                          — compiler driver
    #   targets/<triple>/finkrt       — per-target runtimes (host + cross-targets)
    #
    # `find_finkrt` locates runtimes relative to the `fink` binary's own
    # directory (see src/compile/mod.rs), so the `fink` binary and the
    # `targets/` tree must stay siblings. We install both into libexec and
    # expose `fink` on PATH via a symlink in bin — `std::env::current_exe`
    # resolves symlinks on both macOS and Linux, so runtime discovery still
    # lands in libexec.
    libexec.install "fink", "targets"
    bin.install_symlink libexec/"fink"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fink --version")
  end
end
