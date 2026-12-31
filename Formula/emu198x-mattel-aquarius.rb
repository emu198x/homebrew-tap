class Emu198xMattelAquarius < Formula
  desc "Mattel Aquarius headless runner with shell-backed script + MCP parity — Z80 + memory-mapped char display"
  homepage "https://emu198x.github.io/"
  version "0.81.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/emu198x/emu198x/releases/download/v0.81.0/emu198x-mattel-aquarius-aarch64-apple-darwin.tar.gz"
    sha256 "29f4f8615a36c96e01bedc4592ff1cb9f8b070a84e55faa2e950c944f3f951a2"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/emu198x/releases/download/v0.81.0/emu198x-mattel-aquarius-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b35f98bb96a559d07103b48c61b93fa0a7b4a3fd7dd91fb8a36546c033e9296"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/emu198x/releases/download/v0.81.0/emu198x-mattel-aquarius-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1cf0b9abbea6460cfe55b10010431aa01840916ba3b9b7032648226725168839"
    end
  end
  license "GPL-2.0-or-later"
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/emu198x/emu198x/releases/download/v0.71.0/emu198x-mattel-aquarius-x86_64-apple-darwin.tar.gz"
    disable! date: "2026-12-24", because: "no longer supports Intel Macs. The last version that does is 0.71.0: https://github.com/emu198x/emu198x/releases/tag/v0.71.0"
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "emu198x-mattel-aquarius"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "emu198x-mattel-aquarius"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "emu198x-mattel-aquarius"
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
