class Emu198xDragon < Formula
  desc "Native Dragon 32/64 verifier with interactive UI, headless harness, and MCP modes"
  homepage "https://emu198x.github.io/"
  version "0.67.2"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.67.2/emu198x-dragon-aarch64-apple-darwin.tar.gz"
    sha256 "34584ab08a2389e86153ad25f12e5b06a9f47f90114d1968bfe72f9039047bb6"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.67.2/emu198x-dragon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c34359dfedf67ee02d6eca901444cfd5a5e86a334dd552478b3ff1486fdc385b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.67.2/emu198x-dragon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c60dfd538d135ac58c0f3785e6c93e48942b0305c9703317b222ad8c5acd5aee"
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
