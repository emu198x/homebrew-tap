class Emu198xTandyCoco < Formula
  desc "Native Tandy CoCo emulator (copied from emu198x-dragon)"
  homepage "https://emu198x.github.io/"
  version "0.68.3"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.68.3/emu198x-tandy-coco-aarch64-apple-darwin.tar.gz"
    sha256 "4a2bf6139d006e9f3388a149c83bd0d82fa8187b5ad4c64ae7949043b53e83b7"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.68.3/emu198x-tandy-coco-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0b7a071d33192f90846556e745a3be06d03ce2fd4bcc74fc239cd5065a41064"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.68.3/emu198x-tandy-coco-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2451c3d427d97b33ae70fcfdfaf10cb54a69ad517e88cbc6d631ca27412c1ec8"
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
