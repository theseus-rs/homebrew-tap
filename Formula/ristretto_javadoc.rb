# frozen_string_literal: true

class RistrettoJavadoc < Formula
  desc "A Java compliant javadoc API documentation generator library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_javadoc/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_javadoc-aarch64-apple-darwin.tar.xz"
      sha256 "087d82d99a952dc8adeab033ba55fbf78ba40ec00ddcfc3c8b79b49ec7164602"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_javadoc-x86_64-apple-darwin.tar.xz"
      sha256 "abde790688d23fde2f71c6e00d213880305d68d25cbd1cb92d02c0ad6a695a73"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_javadoc-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "27c7349a0a712105f5717b0e16f05b902b83bf902ee395203bc54d1f80bb3053"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_javadoc-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ebc87e967cd15ffc76018e29832c6b622c0b85aab2afb582968c80a11364e32e"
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
      bin.install "javadoc"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "javadoc"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "javadoc"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "javadoc"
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
