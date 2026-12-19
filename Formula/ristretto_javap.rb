# frozen_string_literal: true

class RistrettoJavap < Formula
  desc "A Java 25 compliant javap disassembler library and CLI."
  homepage "https://theseus-rs.github.io/ristretto/ristretto_javap/"
  version "0.37.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_javap-aarch64-apple-darwin.tar.xz"
      sha256 "5e1f87683688da4f77ff98aeda7472f0694981745d6a87d5a2b103cefba145e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_javap-x86_64-apple-darwin.tar.xz"
      sha256 "dff1169def69721409a84d1b536a054c06855b0c7779d872b1b96d1c7d2fadc6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_javap-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5f3def3d74ba5ea85efd5e25a35f250d2ba5ce95f8f37be6f64a51845370308e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/theseus-rs/ristretto/releases/download/v0.37.0/ristretto_javap-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "08cdd83e4ea595f764269fa3eb707e7c67a99929158d0ba5d55140bc64c52ccf"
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
      bin.install "javap"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "javap"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "javap"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "javap"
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
