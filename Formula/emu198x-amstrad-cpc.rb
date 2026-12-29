class Emu198xAmstradCpc < Formula
  desc "Amstrad CPC464 runner with shell-backed UI, script and MCP parity — Z80 + Gate Array + HD6845S + AY-3-8912"
  homepage "https://emu198x.github.io/"
  version "0.63.2"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/emu198x/amstrad-cpc/releases/download/emu198x-amstrad-cpc-v0.63.2/emu198x-amstrad-cpc-aarch64-apple-darwin.tar.gz"
    sha256 "0dee4fca9b6173f8cdb38895aefc0caf279a5661e9c93dd3f2371bedef1ed798"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/amstrad-cpc/releases/download/emu198x-amstrad-cpc-v0.63.2/emu198x-amstrad-cpc-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca45a92a4053957ac71439a14616cbd64ce81d358cd0afa03d8df1f93d8cf1f0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/amstrad-cpc/releases/download/emu198x-amstrad-cpc-v0.63.2/emu198x-amstrad-cpc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b37da114f56351fafab13aabf525e96b859a00523fdc114f8f420a1e8c1b5d3f"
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
