# frozen_string_literal: true

class RistrettoJava < Formula
  desc "A Java Virtual Machine (JVM) CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_java/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_java-aarch64-apple-darwin.tar.xz"
      sha256 "c674562989a557e58f461a516ce85c4f4b61a1c28312fcb8f583e6b774f971e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_java-x86_64-apple-darwin.tar.xz"
      sha256 "381fc528f8038c330c9471ab6efde64c87218b7b950f4b06a8aedccec1178524"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_java-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f41ed958e904c38b8c524d53e5ca6e67379f30b52ed59e3eb2fabc109128c6bd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_java-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "559dcfa1198152b3389f71a46054c71739006d6cafe1dc61237d93ca7625ebcd"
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
      bin.install "java"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "java"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "java"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "java"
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
