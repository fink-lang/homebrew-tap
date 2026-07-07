class Fink < Formula
  desc "ƒink — a functional programming language and compiler toolchain"
  homepage "https://github.com/fink-lang/fink"
  version "0.100.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.100.0/fink-0.100.0-aarch64-apple-darwin.tar.gz"
      sha256 "77996ac2db6241e1794106d46622c361a8df4e243b68213a60562ba778aedc41"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.100.0/fink-0.100.0-x86_64-apple-darwin.tar.gz"
      sha256 "fe416797831e45f5f8a380998fce34e2f03938401d364ee016215aaaa9ba4d0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.100.0/fink-0.100.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e278a057246589e239b88747476b554486b1f7278afb637d11dea9cce42e7980"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.100.0/fink-0.100.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dc36d05bb5b87ff6ee16bd865c104831c573eacc8f54e0cd1bed0b8d509aadea"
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
