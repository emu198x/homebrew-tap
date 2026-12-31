class Emu198xC64 < Formula
  desc "Native Commodore 64 verifier with interactive UI, headless script, and MCP modes"
  homepage "https://emu198x.github.io/"
  version "0.77.2"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/emu198x/emu198x/releases/download/v0.77.2/emu198x-c64-aarch64-apple-darwin.tar.gz"
    sha256 "40afae70cd7ad47658673a25a1af0166dbb8e45e41eb54a7a7cf8d4f52d3908d"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/emu198x/releases/download/v0.77.2/emu198x-c64-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cbc83aa8b6705e9f15727736562a51256fd81dace573be25d37e09dd0e1260dd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/emu198x/releases/download/v0.77.2/emu198x-c64-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "faaf55a1f068d9072a6234af0d53ad2531c341c2bcd1db01985000b9a2080000"
    end
  end
  license "GPL-2.0-or-later"
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/emu198x/emu198x/releases/download/v0.71.0/emu198x-c64-x86_64-apple-darwin.tar.gz"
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
      bin.install "emu198x-c64"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "emu198x-c64"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "emu198x-c64"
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
