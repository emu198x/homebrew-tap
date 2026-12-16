class Emu198xTandyCoco < Formula
  desc "Native Tandy CoCo emulator (copied from emu198x-dragon)"
  homepage "https://emu198x.github.io/"
  version "0.56.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/emu198x/releases/download/v0.56.0/emu198x-tandy-coco-aarch64-apple-darwin.tar.gz"
      sha256 "31d0c2b6a2d2ccf8ee208173ce27567ce9ad3a12322eb41655318a892668f036"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/emu198x/releases/download/v0.56.0/emu198x-tandy-coco-x86_64-apple-darwin.tar.gz"
      sha256 "c028c0774d8878e121a712a7e9bc8674463984010852c949af04ffde2aa94588"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/emu198x/releases/download/v0.56.0/emu198x-tandy-coco-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cceba947f0303a6ab26dd727a94650e023b20bdbfb7979e10872d3b2b241a3f3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/emu198x/releases/download/v0.56.0/emu198x-tandy-coco-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa0cfdaa659ef7ab284d0f7da986c6fe606834166c11640b6d3cbe805e2a0cef"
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
