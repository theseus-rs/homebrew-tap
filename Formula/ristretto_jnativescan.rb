# frozen_string_literal: true

class RistrettoJnativescan < Formula
  desc "A Java compliant jnativescan static native-access scanner library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_jnativescan/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jnativescan-aarch64-apple-darwin.tar.xz"
      sha256 "eea986ce8e8989fe24eb0e87f7f101254f6f933401963917fdde31ffd8210772"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jnativescan-x86_64-apple-darwin.tar.xz"
      sha256 "286e5fd28fe02e163c96b2dce1d5e90ec092c705d612cc5fadb9f797259ec430"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jnativescan-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d790e26277d19e373fe84f28c7c366d74364d8daa76c0eb6a7e47a27f9fd076b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jnativescan-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9a9b4d6004e3ab70db5f0b7943e9e98ac9e40613a155b7a79b7a96c9707347b7"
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
      bin.install "jnativescan"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jnativescan"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jnativescan"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jnativescan"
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
