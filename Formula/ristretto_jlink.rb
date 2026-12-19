# frozen_string_literal: true

class RistrettoJlink < Formula
  desc "A Java compliant jlink custom runtime image linker library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_jlink/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jlink-aarch64-apple-darwin.tar.xz"
      sha256 "8b03168bec6ee75cfb820d0399297f9cb3a0052aa9f9b3244155eb0ecc47a5b4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jlink-x86_64-apple-darwin.tar.xz"
      sha256 "58eee014b6542d789dcd2929fe6ef9dea011de8ac337b561d54c7a97580b7daf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jlink-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8f95f3fa2bddb4eb365210cc74fae5503dc95663441b3470e57452eb61f9fa91"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jlink-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3fb15d77f6f8304cd3cff65a91cbbc35ad2e8478fd9fdc6968fbec767914a9a6"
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
      bin.install "jlink"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jlink"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jlink"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jlink"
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
