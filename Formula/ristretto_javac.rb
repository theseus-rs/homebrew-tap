# frozen_string_literal: true

class RistrettoJavac < Formula
  desc "A Java compiler (javac) library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_javac/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_javac-aarch64-apple-darwin.tar.xz"
      sha256 "2815916aaa3e890ea507222468337fdb82b3890a87192a1df0f87756fffe512c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_javac-x86_64-apple-darwin.tar.xz"
      sha256 "f1181a59d01271b2be9f0360a1bc0df4d96934df1319f4f735b03db129ad6317"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_javac-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "acb27ac1526ad6169c7cd66d6d9ef15b6d1f50a1c17a3cc7e232f5d9df35b0b3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_javac-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6daea0881062547571124c2161e450d6ebed581f7089f04b654f582fcffcca9b"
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
      bin.install "javac"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "javac"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "javac"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "javac"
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
