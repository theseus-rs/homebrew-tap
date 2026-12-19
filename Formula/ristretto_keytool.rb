# frozen_string_literal: true

class RistrettoKeytool < Formula
  desc "A Java compliant keytool key and certificate management library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_keytool/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_keytool-aarch64-apple-darwin.tar.xz"
      sha256 "4f741ab4c064a7fe125ed3d4f3d73b8e840d37fee89a13e6e544366fcdef1bcb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_keytool-x86_64-apple-darwin.tar.xz"
      sha256 "9f78938bd5632dfe8fd04addcad07f88ff4976561dc57fe85202de941a959b1b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_keytool-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ee3f28ab5ca02d00f7e9fe35aeb5c04335551fe9ac2e8eae3a9cd0e3ee394a14"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_keytool-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "40574e83bf9bddb1fd4863957d6f475c93f84ef7e76ec01399b360aff9611be6"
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
      bin.install "keytool"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "keytool"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "keytool"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "keytool"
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
