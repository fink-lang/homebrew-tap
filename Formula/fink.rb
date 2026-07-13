class Fink < Formula
  desc "ƒink — a functional programming language and compiler toolchain"
  homepage "https://github.com/fink-lang/fink"
  version "0.101.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.101.0/fink-0.101.0-aarch64-apple-darwin.tar.gz"
      sha256 "8ddfcbd96e9439d4bb71005d7e1cd198dda440265a722c8cd49dd6f30a3a2ff4"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.101.0/fink-0.101.0-x86_64-apple-darwin.tar.gz"
      sha256 "1b9878affe8b23408adb8bd36fb580fbb4b4166f2c7835f121b3979a5788d6ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fink-lang/fink/releases/download/v0.101.0/fink-0.101.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3881547066cecaf99ead61916204338b53452147399cf550919f9e26de55077c"
    end
    on_intel do
      url "https://github.com/fink-lang/fink/releases/download/v0.101.0/fink-0.101.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "da8bf50cdae2c575b6acda6731fb100a64d430061d3b169eddd6047e8386a3ff"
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
