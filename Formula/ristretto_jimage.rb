# frozen_string_literal: true

class RistrettoJimage < Formula
  desc "A Java compliant JImage reader, writer, library, and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_jimage/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jimage-aarch64-apple-darwin.tar.xz"
      sha256 "9fd7dce61d9152d646f2247aeddcaf6927cded3889c5a62820c967b1a6667237"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jimage-x86_64-apple-darwin.tar.xz"
      sha256 "a2aa4d140ef58280a428395aa0df6168242dd35a80ffd1a98d409eae0afb7836"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jimage-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e3f4265da901f75665a8b5dd0bf51b0540e7253f8eb563e5d9f9a4a37476a384"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_jimage-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5122340ce9ada2ada3e68eee12e79fbe5d8b6e7a4f00256487eac9f7293c92a9"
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
      bin.install "jimage"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "jimage"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "jimage"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "jimage"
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
