class Water < Formula
  desc "Cross-platform tooling for WaterUI applications"
  homepage "https://github.com/water-rs/waterui"
  version "0.6.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/water-rs/waterui/releases/download/cli/v0.6.1/waterui-cli-aarch64-apple-darwin.tar.xz"
      sha256 "9af9a98f4fe23ffd5b78075ea7c4ed6034fa89dd6cadf587571a044c321e84b9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/water-rs/waterui/releases/download/cli/v0.6.1/waterui-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bc1a51b0c62beb60fb6290393402f19a7c9c9d5d94bdf563727cf5f869b688c3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/water-rs/waterui/releases/download/cli/v0.6.1/waterui-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "09b1a8ae366ce837033f967c0ac65fe60160ded621c775ed6b87b23132e2a61b"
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
