class Water < Formula
  desc "Cross-platform tooling for WaterUI applications"
  homepage "https://github.com/water-rs/waterui"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/water-rs/waterui/releases/download/cli/v0.6.0/waterui-cli-aarch64-apple-darwin.tar.xz"
      sha256 "2e0a4d64ad1be7022e5a795ec2db3fb573cd3f27922c5dfa47d1bc3e45a7ab45"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/water-rs/waterui/releases/download/cli/v0.6.0/waterui-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "340dfff4297f4309141fbcb3eacf8a02fad5f835bff26747fa667e7677a0c2c9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/water-rs/waterui/releases/download/cli/v0.6.0/waterui-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "566439c64678b6bc969b350f3dca6fcd11b3c879a69d04cd134299764233b897"
    end
  end
  license any_of: ["Apache-2.0", "MIT"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-pc-windows-gnu": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
      bin.install "water"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "water"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "water"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
    generate_completions_from_executable(bin/"water", "completions")
  end
end
