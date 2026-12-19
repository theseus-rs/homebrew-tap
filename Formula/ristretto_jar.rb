# frozen_string_literal: true

class RistrettoJar < Formula
  desc "A Java compliant jar archive library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_jar/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jar-aarch64-apple-darwin.tar.xz"
      sha256 "964df2fe1fdd6bf3a1c8036e2dc5588b5b6b2a86a50ee805dc8037821b2dbe93"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jar-x86_64-apple-darwin.tar.xz"
      sha256 "bf706ed3b328374b73c57a4d89e8ff10b481a51c45c2525757a5327dd13b9b9f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jar-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9f0d0a074fdbadff3ff81d644634e03e44676d7fc9bf2b0c4d1b077b941a9acb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jar-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cec5b390ddf8b2cbfc0f5e7df6297297fcef16388ec654a49b2c5928a04fed04"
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
      bin.install "jar"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jar"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jar"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jar"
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
