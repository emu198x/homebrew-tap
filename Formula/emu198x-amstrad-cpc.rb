class Emu198xAmstradCpc < Formula
  desc "Amstrad CPC464 runner with shell-backed UI, script and MCP parity — Z80 + Gate Array + HD6845S + AY-3-8912"
  homepage "https://emu198x.github.io/"
  version "0.62.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/amstrad-cpc/releases/download/emu198x-amstrad-cpc-v0.62.0/emu198x-amstrad-cpc-aarch64-apple-darwin.tar.gz"
      sha256 "89f70ebdc1b7b789196a3241505afd06a662cb79a8b5f54a5598f9c9a4a98d1e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/amstrad-cpc/releases/download/emu198x-amstrad-cpc-v0.62.0/emu198x-amstrad-cpc-x86_64-apple-darwin.tar.gz"
      sha256 "74f9f50fad3ae00560111e2d74ec5d9002942f11714ec62d121452c79bd226ca"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/amstrad-cpc/releases/download/emu198x-amstrad-cpc-v0.62.0/emu198x-amstrad-cpc-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d816c2064c74dd1faaa0f18c099b84aa28fcb2b5286085453ba233676e7e80a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/amstrad-cpc/releases/download/emu198x-amstrad-cpc-v0.62.0/emu198x-amstrad-cpc-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6d137e005cb5eac1a749a8acaf63462710e2f837083c1e2ba2980c92bffb675b"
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
      bin.install "emu198x-amstrad-cpc"
    end
    if OS.mac? && Hardware::CPU.intel?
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
