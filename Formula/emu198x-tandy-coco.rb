class Emu198xTandyCoco < Formula
  desc "Native Tandy CoCo emulator (copied from emu198x-dragon)"
  homepage "https://emu198x.github.io/"
  version "0.67.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.67.2/emu198x-tandy-coco-aarch64-apple-darwin.tar.gz"
      sha256 "6d228fb2dbcbfbd9f291937abba74e6fdea3819be99c948c5882887c32557af7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.67.2/emu198x-tandy-coco-x86_64-apple-darwin.tar.gz"
      sha256 "35e339d81ed36efa264b86298a2769dbfd3ccc99495c7be5188408565534456f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.67.2/emu198x-tandy-coco-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7724b2d9e8c841c32062ed270e017f6a101890a04c9b5ea270ccdf5a91c4143d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.67.2/emu198x-tandy-coco-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "060b7d497db66e556d06fd26bc49ba11b0a90eb694a758e788ec9fbc7a670b5a"
    end
  end
  license "GPL-2.0-or-later"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
    if OS.mac? && Hardware::CPU.intel?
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
