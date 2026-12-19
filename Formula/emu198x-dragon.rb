class Emu198xDragon < Formula
  desc "Native Dragon 32/64 verifier with interactive UI, headless harness, and MCP modes"
  homepage "https://emu198x.github.io/"
  version "0.66.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.66.1/emu198x-dragon-aarch64-apple-darwin.tar.gz"
      sha256 "7dab41f8d73e23011a8b71423abcfb09201268388f7006b40919b6646d20f2fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.66.1/emu198x-dragon-x86_64-apple-darwin.tar.gz"
      sha256 "df40ff3569a6a2e311a0dee1b597ab126f0c0a054879ba324719c79239d046ca"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.66.1/emu198x-dragon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "adc2a474784600885e813cd6b8b5fa63c05f94dff2deed6b9dd52c6f5261b9b4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.66.1/emu198x-dragon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7cf79cedfc3943771a76f66888481625ed87f45268a62a091e1de93a4d775b22"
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
      bin.install "emu198x-dragon"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "emu198x-dragon"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "emu198x-dragon"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "emu198x-dragon"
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
