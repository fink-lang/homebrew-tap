class Fink < Formula
  desc "ƒink — a functional programming language and compiler toolchain"
  homepage "https://github.com/fink-lang/fink"
  version "0.96.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.96.0/fink-0.96.0-aarch64-apple-darwin.tar.gz"
      sha256 "c8bda43f78c77e51331f2f960cedd076dd87c28af152e7cf915c7cfddb9687d6"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.96.0/fink-0.96.0-x86_64-apple-darwin.tar.gz"
      sha256 "1a103fdfb025cd702d784ac4306e20a4e1f02043687194a88d98583d90dc8b68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.96.0/fink-0.96.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe15ccdcff9c5b9b8633bec6a8cc48de5b876bd08c7951e0e7538c575f135121"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.96.0/fink-0.96.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "09b6749591eead9ff9474e8f11a41c254b9010b510b4c9cca79980c78bb4ea89"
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
