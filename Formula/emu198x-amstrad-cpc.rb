class Emu198xAmstradCpc < Formula
  desc "Amstrad CPC464 runner with shell-backed UI, script and MCP parity — Z80 + Gate Array + HD6845S + AY-3-8912"
  homepage "https://emu198x.github.io/"
  version "0.63.3"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/emu198x/amstrad-cpc/releases/download/emu198x-amstrad-cpc-v0.63.3/emu198x-amstrad-cpc-aarch64-apple-darwin.tar.gz"
    sha256 "62e787320c5c15d97e32f1a2c7cb984f4b4466b9d5fecd2689511e3fe19a7dff"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/amstrad-cpc/releases/download/emu198x-amstrad-cpc-v0.63.3/emu198x-amstrad-cpc-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1bcf3b34a2ed64002cf15c06b7dba38a06540bfbc310799c361a6fe16b6e594a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/amstrad-cpc/releases/download/emu198x-amstrad-cpc-v0.63.3/emu198x-amstrad-cpc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "56812960797d2f649325ad178d1fa5199d54ec1d6c3a238f1abd7b42054b06d8"
    end
  end
  license "GPL-2.0-or-later"
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/emu198x/amstrad-cpc/releases/download/emu198x-amstrad-cpc-v0.63.0/emu198x-amstrad-cpc-x86_64-apple-darwin.tar.gz"
    disable! date: "2026-12-24", because: "no longer supports Intel Macs. The last version that does is 0.63.0: https://github.com/emu198x/amstrad-cpc/releases/tag/emu198x-amstrad-cpc-v0.63.0"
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
      bin.install "emu198x-amstrad-cpc"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "emu198x-amstrad-cpc"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "emu198x-amstrad-cpc"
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
