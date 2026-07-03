class Fink < Formula
  desc "ƒink — a functional programming language and compiler toolchain"
  homepage "https://github.com/fink-lang/fink"
  version "0.97.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.97.0/fink-0.97.0-aarch64-apple-darwin.tar.gz"
      sha256 "7daf11aea2f3cd3bb4e9e1972e1be3ebf867506f380fbe34e6872cad859c269d"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.97.0/fink-0.97.0-x86_64-apple-darwin.tar.gz"
      sha256 "21320b9c51eda29fde18daae81db46932a30b8b98a514d2dd864ef036738db62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.97.0/fink-0.97.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28b254541848a805ad39b1d8eedb050279583b8abc4f4b3f4236052eb893b007"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.97.0/fink-0.97.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25303164b30bc28d5c3214b860c6201c474f05c9b9e811db1337e9dc3665332c"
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
