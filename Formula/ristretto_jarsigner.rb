# frozen_string_literal: true

class RistrettoJarsigner < Formula
  desc "A Java compliant jarsigner JAR signing and verification library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_jarsigner/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jarsigner-aarch64-apple-darwin.tar.xz"
      sha256 "7f8187a041e661a2937ab7037999893c554968a35b5131da3fb3f6072a8bf1af"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jarsigner-x86_64-apple-darwin.tar.xz"
      sha256 "f438cb3bcbb996e557a1658434682f1d73a72dfec0cff27f46f221aca6e22c64"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jarsigner-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9564bd00c3648e0e01623efa7b7ceba4eb1c3702b41752163a085a1f564414b4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jarsigner-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "790a253a1bd91a12034cb6734408b2a0e11a212ba483befacd5361c5c197df5b"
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
      bin.install "jarsigner"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jarsigner"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jarsigner"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jarsigner"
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
