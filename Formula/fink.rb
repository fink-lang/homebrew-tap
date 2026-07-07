class Fink < Formula
  desc "ƒink — a functional programming language and compiler toolchain"
  homepage "https://github.com/fink-lang/fink"
  version "0.99.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.99.0/fink-0.99.0-aarch64-apple-darwin.tar.gz"
      sha256 "47e17e441ca9083b2af19c499fe9f0c394a7da28297ed9f82f3f0086e56f44a5"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.99.0/fink-0.99.0-x86_64-apple-darwin.tar.gz"
      sha256 "25c85ff810813ce6af98c39df2adc2ac8e1e0dcf812ebc01c6aa5821a24fdb83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.99.0/fink-0.99.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e3f57e67c83e96a2cbe74188961538a6a01c9ee0337ac29162ed5fcafac143d"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.99.0/fink-0.99.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8027aaf4d74d5848849268df4e942a8bdcb78581c56d748436e9a8873321277e"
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
