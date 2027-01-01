class Emu198xTandyCoco < Formula
  desc "Native Tandy CoCo emulator (copied from emu198x-dragon)"
  homepage "https://emu198x.github.io/"
  version "0.68.2"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.68.2/emu198x-tandy-coco-aarch64-apple-darwin.tar.gz"
    sha256 "64c6e884ee711256dce91dfd6213d2d9c8d51567ab1beb482a081e709020408b"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.68.2/emu198x-tandy-coco-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d69333fce22bae6531c6ba6e7bc559d4ef92c68fba475bd44846cf01b2665be5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.68.2/emu198x-tandy-coco-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9496c3f2f2dcab4fa3a26d714a9fde809dcb197d07dba1d021a476a56b9c8f87"
    end
  end
  license "GPL-2.0-or-later"
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.68.0/emu198x-tandy-coco-x86_64-apple-darwin.tar.gz"
    disable! date: "2026-12-24", because: "no longer supports Intel Macs. The last version that does is 0.68.0: https://github.com/emu198x/tandy-coco/releases/tag/emu198x-tandy-coco-v0.68.0"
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
      bin.install "emu198x-tandy-coco"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "emu198x-tandy-coco"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "emu198x-tandy-coco"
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
