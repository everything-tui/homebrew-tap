class BwTui < Formula
  desc "Terminal UI for Vaultwarden"
  homepage "https://github.com/everything-tui/bw-tui"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/everything-tui/bw-tui/releases/download/v0.3.0/bw-tui-aarch64-apple-darwin.tar.xz"
      sha256 "d6a5cbb59d3cbf2f5d594a5e4790b5d9b99532d2340695876b9352783915f699"
    end
    if Hardware::CPU.intel?
      url "https://github.com/everything-tui/bw-tui/releases/download/v0.3.0/bw-tui-x86_64-apple-darwin.tar.xz"
      sha256 "b5bc31973a1d62e013cbfb192e5c2ca7fcad8469341b8990c0b828d681f23e45"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/everything-tui/bw-tui/releases/download/v0.3.0/bw-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c4ce86d81e3140a66b84c937baf0f13408afd39bb6fbd7608d57e12e94ede6ea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/everything-tui/bw-tui/releases/download/v0.3.0/bw-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ba684e4c81220c0f3335b42b1bb66d666a2250356b952ccafd34d3be3dc1ba80"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-pc-windows-gnu":             {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "bw-tui"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "bw-tui"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "bw-tui"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "bw-tui"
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
