# frozen_string_literal: true

class RistrettoJfr < Formula
  desc "A Java compliant JFR recording library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_jfr/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jfr-aarch64-apple-darwin.tar.xz"
      sha256 "48af3a372e10360ece77cc2aff27d5f63966b8df164f7c2dc9a2029d186092b9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jfr-x86_64-apple-darwin.tar.xz"
      sha256 "991e4be31d978bfb49abf3b889f4434c1612c20e5433993967e2a67ce489a355"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jfr-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "554c16e83609ebc4b0162b42b278100330bc8ebe691116a8bb1a9c71f8aaac15"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jfr-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "388987d1a5246031b9f3d957fbcd45d2b22f6dafc8b7330d51c4e54bf4050586"
    end
  end
  license any_of: ["Apache-2.0", "MIT"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "jfr"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jfr"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jfr"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jfr"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
