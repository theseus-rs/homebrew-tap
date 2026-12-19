# frozen_string_literal: true

class RistrettoLsp < Formula
  desc "A pure-Rust Java Language Server Protocol (LSP 3.17) library and CLI powered by ristretto_compiler."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_lsp/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_lsp-aarch64-apple-darwin.tar.xz"
      sha256 "36048f0d441d8b5596fc181a7f585f4b92db697e4be6bfaa35a0cdcc34869b29"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_lsp-x86_64-apple-darwin.tar.xz"
      sha256 "dcbeb671a714c4ce75442b7b27254093a16f5cbc27ca25dc82b69aa7651ee66c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_lsp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "10cfd576dc87f9e7d74388aef31ce31c032721bcbae999f69730878e58633010"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_lsp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "271ac7c489fe3653c4d8bd5d57bc639807af02f105a2605ea2224b6f0eff8ad0"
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
      bin.install "ristretto-lsp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ristretto-lsp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ristretto-lsp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ristretto-lsp"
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
