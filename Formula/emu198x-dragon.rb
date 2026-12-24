class Emu198xDragon < Formula
  desc "Native Dragon 32/64 verifier with interactive UI, headless harness, and MCP modes"
  homepage "https://emu198x.github.io/"
  version "0.67.1"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.67.1/emu198x-dragon-aarch64-apple-darwin.tar.gz"
    sha256 "8129d67cd057ecd1a4f586613d6b1da668bef04d84c4bb46b630106ae06fcaf9"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.67.1/emu198x-dragon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "27c4928eac314fce068922f466c0f1cbe380ec70cada9f4612b741c14887b42a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.67.1/emu198x-dragon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea4bea757b8176021d87211e6c5b5faf09885448d3b896781b1ecf75c9c3abf2"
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
