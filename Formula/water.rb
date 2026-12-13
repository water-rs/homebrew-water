class Water < Formula
  desc "Cross-platform tooling for WaterUI applications"
  homepage "https://github.com/water-rs/waterui"
  version "0.6.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/water-rs/waterui/releases/download/cli/v0.6.2/waterui-cli-aarch64-apple-darwin.tar.xz"
      sha256 "addc4aa964856f09dd74f0f6fc94793242fd7974ead49478e8bba746776e19b9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/water-rs/waterui/releases/download/cli/v0.6.2/waterui-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6b2b84b7712d2f6db6cfddbb8ad2c4061c56a3a98a686942117c6bc1444b5036"
    end
    if Hardware::CPU.intel?
      url "https://github.com/water-rs/waterui/releases/download/cli/v0.6.2/waterui-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "26fb29bffc6bb699e20e6c4f8531e52b5f42e6b824f480dbe4d04941280e917e"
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
