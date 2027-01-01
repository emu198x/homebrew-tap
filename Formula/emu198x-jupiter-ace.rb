class Emu198xJupiterAce < Formula
  desc "Jupiter Ace headless runner with shell-backed script + MCP parity — Z80A + 8 KB Forth ROM"
  homepage "https://emu198x.github.io/"
  version "0.83.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/emu198x/emu198x/releases/download/v0.83.0/emu198x-jupiter-ace-aarch64-apple-darwin.tar.gz"
    sha256 "d4cf4075c8c4203ebb97b1e28cd0d4f793ac122b05246fed2b15c5dc3f31198e"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/emu198x/releases/download/v0.83.0/emu198x-jupiter-ace-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47b22c33638d2f4ab844476a554dc967439b34436ac0c376c8c3ccf85e6e7485"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/emu198x/releases/download/v0.83.0/emu198x-jupiter-ace-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91f6414143f3c444d039dfe33866d0bfdec94abee58bed9f6e6044677d998fb3"
    end
  end
  license "GPL-2.0-or-later"
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/emu198x/emu198x/releases/download/v0.71.0/emu198x-jupiter-ace-x86_64-apple-darwin.tar.gz"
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
      bin.install "emu198x-jupiter-ace"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "emu198x-jupiter-ace"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "emu198x-jupiter-ace"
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
