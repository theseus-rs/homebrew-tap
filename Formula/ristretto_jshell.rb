# frozen_string_literal: true

class RistrettoJshell < Formula
  desc "A Java compliant jshell REPL library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_jshell/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jshell-aarch64-apple-darwin.tar.xz"
      sha256 "289e845a39137b79d4a7b13a9b7faf09a6cea655ff9c323adb705f68c1cced4a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jshell-x86_64-apple-darwin.tar.xz"
      sha256 "b558153320c1d7aef1823740d1b1bce33674bccfc93a982d8505359de578591d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jshell-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a5ca1a99555fec87af58389cd94a154ab0c3dc2c8bfacbdf79b48c82bada7ab3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jshell-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "46bff53ae828afb16f152ff218d4b236bf8c1f5fd7182723cddee1f896f09576"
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
      bin.install "jshell"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jshell"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jshell"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jshell"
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
