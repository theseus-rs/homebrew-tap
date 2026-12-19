# frozen_string_literal: true

class RistrettoJdeprscan < Formula
  desc "A Java compliant jdeprscan static deprecation scanner library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_jdeprscan/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jdeprscan-aarch64-apple-darwin.tar.xz"
      sha256 "5b2a0cfad12812673941587384a5f04cd12091da74ea2582cc11c318533a3156"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jdeprscan-x86_64-apple-darwin.tar.xz"
      sha256 "3f6780f09f1dc36a7dfe7b3b96d2bee3e60a733a81e43769ac96f35cd71a5737"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jdeprscan-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "31053418145405368ed1f91d932354d08b413f4434bfbd5fae71497cb096948c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jdeprscan-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "359882453bf58e888d9124c483d17f4bdd577a24e97b35a2d9c07633e71c183c"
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
      bin.install "jdeprscan"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jdeprscan"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jdeprscan"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jdeprscan"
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
