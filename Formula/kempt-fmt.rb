class KemptFmt < Formula
  desc "A pre-commit-friendly multi-language formatter (ktfmt, google-java-format, license headers, whitespace)"
  homepage "https://github.com/ZacSweers/kempt"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/ZacSweers/kempt/releases/download/v0.7.0/kempt-fmt-aarch64-apple-darwin.tar.xz"
      sha256 "612282a4d5de9d70781bce6717fa600b2ed58136c97a0a353e1538814cad585e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ZacSweers/kempt/releases/download/v0.7.0/kempt-fmt-x86_64-apple-darwin.tar.xz"
      sha256 "e764362695ebd9781ff730a6bdecf1fee3c012a505f4a337baa8fce705996055"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/ZacSweers/kempt/releases/download/v0.7.0/kempt-fmt-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1e56e9b68698ef27ba1e23959a21de4b39f3b1ff69a5912981372ce68602eabf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/ZacSweers/kempt/releases/download/v0.7.0/kempt-fmt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2d1848b5795c97734b46b4217eb299e0d33d71214bd87846e181edeaeb3a3a6a"
    end
  end
  license "Apache-2.0"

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
      bin.install "kempt"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "kempt"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "kempt"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "kempt"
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
