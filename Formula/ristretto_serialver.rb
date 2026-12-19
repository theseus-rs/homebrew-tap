# frozen_string_literal: true

class RistrettoSerialver < Formula
  desc "A Java compliant serialver serialVersionUID library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_serialver/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_serialver-aarch64-apple-darwin.tar.xz"
      sha256 "8f4a79c095c409d073d10b44b751383283a8cd75e0617d577e8a5f6f9489a458"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_serialver-x86_64-apple-darwin.tar.xz"
      sha256 "a2c39d32d48d1ba5e8a8a8b371df0a77e4fe37f53637bf44fd3d2cf75177f253"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_serialver-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "847a4212f56818f27df647b8dbae18720c3735c0a5bd05e5cabb9ca65e1b18a0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_serialver-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "874dfae3daff59a0543314ab9aecfb0be49b25f6c9639f0982cbef51824ffcf4"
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
      bin.install "serialver"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "serialver"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "serialver"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "serialver"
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
