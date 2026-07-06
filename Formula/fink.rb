class Fink < Formula
  desc "ƒink — a functional programming language and compiler toolchain"
  homepage "https://github.com/fink-lang/fink"
  version "0.98.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.98.0/fink-0.98.0-aarch64-apple-darwin.tar.gz"
      sha256 "e99f1eccb4811ca6699cdf7d1133bdbf15dd67c2ecaadc379fc917c93e84f0a1"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.98.0/fink-0.98.0-x86_64-apple-darwin.tar.gz"
      sha256 "3cd40ba73f02f1e3e3121cd72d4b666e89ea6f518662fbdf4babd2853dd599ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.98.0/fink-0.98.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bfacffda0cae35a8257317f575ad448eb58d30ef2e4a80ba15798a9e50d19f59"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.98.0/fink-0.98.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9405cea626a36e53f2acae1c4423753d8ab1187fc461b25378593a76575cef9"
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
