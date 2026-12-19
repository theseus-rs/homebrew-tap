# frozen_string_literal: true

class RistrettoJdeps < Formula
  desc "A Java compliant jdeps static bytecode dependency analyzer library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_jdeps/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jdeps-aarch64-apple-darwin.tar.xz"
      sha256 "77d780c5ddc925ede5125b22aec03a7ffd2e206779af31ed33503f303b692e55"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jdeps-x86_64-apple-darwin.tar.xz"
      sha256 "cf02a07bb17ee03d0af40408fb49e41b39c0f0c2a971334a9013536c9f2bd6ae"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jdeps-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2e59cfd9f81418e4a5c7cd7d747d6a9b34fea547656d4d1c38d1beaa8edf007f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jdeps-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1859e6fa099245502570f774f11e0f15426a85456639594c6997a7046ad8b984"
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
      bin.install "jdeps"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jdeps"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jdeps"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jdeps"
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
