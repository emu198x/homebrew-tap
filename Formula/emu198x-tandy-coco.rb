class Emu198xTandyCoco < Formula
  desc "Native Tandy CoCo emulator (copied from emu198x-dragon)"
  homepage "https://emu198x.github.io/"
  version "0.68.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.68.0/emu198x-tandy-coco-aarch64-apple-darwin.tar.gz"
      sha256 "ec7b3f75fe9dde32db567562b9f43d741c6559e232094b5f58b5dcc66e91d7f7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.68.0/emu198x-tandy-coco-x86_64-apple-darwin.tar.gz"
      sha256 "a102457dcb26865b04ddc1e7db3ba92db917cb0fd899fc33acf2111d2a27534c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.68.0/emu198x-tandy-coco-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "338fc57585d75314b3b2fc6765d339edb3a1a57d80854339eff6635e87541f11"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/tandy-coco/releases/download/emu198x-tandy-coco-v0.68.0/emu198x-tandy-coco-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "398f93ae5e0dbb7a264dcbb8381433e88f7144a6d3df0747ff10155eb73b40d1"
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
