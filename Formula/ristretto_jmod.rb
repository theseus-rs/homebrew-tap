# frozen_string_literal: true

class RistrettoJmod < Formula
  desc "A Java compliant jmod archive library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_jmod/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jmod-aarch64-apple-darwin.tar.xz"
      sha256 "16a6e04106a74ec7d7dfaf90d94e955c18a60aff8c871407721f465148571dde"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jmod-x86_64-apple-darwin.tar.xz"
      sha256 "2e9d578fedf9998ba49c6752d2f2e08575ba35347e7e1a1c63a7c9b9913e4acc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jmod-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7222a958f2107d647cda6de59fe35196b8c00c711a67f0f8d757b25af7977c65"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jmod-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8fe4cec2205ac653d2e3cb2f173cf491aee43f4bcd5e35e2f67ce74057c9aa9c"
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
      bin.install "jmod"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jmod"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jmod"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jmod"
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
