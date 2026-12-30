class Emu198xCommodoreVic20 < Formula
  desc "Commodore VIC-20 headless runner with shell-backed script + MCP parity"
  homepage "https://emu198x.github.io/"
  version "0.76.2"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/emu198x/emu198x/releases/download/v0.76.2/emu198x-commodore-vic-20-aarch64-apple-darwin.tar.gz"
    sha256 "5b588625479b1ab6608a12e7257329a286aa873b447dc66e2557fa21d55ea3ca"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/emu198x/releases/download/v0.76.2/emu198x-commodore-vic-20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c87367b163f2648e625bc7569a20ec317c164068fb9795efe701e6c9e1b21bc5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/emu198x/releases/download/v0.76.2/emu198x-commodore-vic-20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "916a8d85e57a9e2a84422b28ad57ae10bb2349ababeaee23d1eec506470ebe5e"
    end
  end
  license "GPL-2.0-or-later"
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/emu198x/emu198x/releases/download/v0.71.0/emu198x-commodore-vic-20-x86_64-apple-darwin.tar.gz"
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
      bin.install "emu198x-commodore-vic-20"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "emu198x-commodore-vic-20"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "emu198x-commodore-vic-20"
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
