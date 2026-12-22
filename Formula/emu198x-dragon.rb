class Emu198xDragon < Formula
  desc "Native Dragon 32/64 verifier with interactive UI, headless harness, and MCP modes"
  homepage "https://emu198x.github.io/"
  version "0.66.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.66.3/emu198x-dragon-aarch64-apple-darwin.tar.gz"
      sha256 "a6d34d7d68d73d38e356ffe3f9313a3c7bc99655f50c83c693e2bf1e9d27e021"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.66.3/emu198x-dragon-x86_64-apple-darwin.tar.gz"
      sha256 "3c85448e6b173f64392bb1cae2fc7877133ea44776b20a8fa4f859650000ee76"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.66.3/emu198x-dragon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c8514b9da932d010095365b467fa98f054cf9db4fad99bb2a5ed51369035e29b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/emu198x/dragon/releases/download/emu198x-dragon-v0.66.3/emu198x-dragon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "564e75f62a659fbcdef47b6969d1aa8c2aa57834a90155a3824aac7063c10b49"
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
