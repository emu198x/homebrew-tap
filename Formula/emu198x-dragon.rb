class Emu198xDragon < Formula
  desc "Native Dragon 32/64 verifier with interactive UI, headless harness, and MCP modes"
  homepage "https://emu198x.github.io/"
  version "0.67.3"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.67.3/emu198x-dragon-aarch64-apple-darwin.tar.gz"
    sha256 "052105cca87ee2124528b4e2c4549e9f60a1156edcf74275e4cfaffd3570db43"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.67.3/emu198x-dragon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b7d92d4f41ac220da06874e0d7de776738ea990b2de41aa371030e3785aa5978"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.67.3/emu198x-dragon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e338b140f351a724dab70bec2f4ef111b18f2b0d06cdfbb5f087f1b1de75def6"
    end
  end
  license "GPL-2.0-or-later"
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.67.0/emu198x-dragon-x86_64-apple-darwin.tar.gz"
    disable! date: "2026-12-24", because: "no longer supports Intel Macs. The last version that does is 0.67.0: https://github.com/emu198x/dragon/releases/tag/emu198x-dragon-v0.67.0"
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
      bin.install "emu198x-dragon"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "emu198x-dragon"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "emu198x-dragon"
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
