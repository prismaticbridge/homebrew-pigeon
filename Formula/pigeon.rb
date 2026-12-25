class Pigeon < Formula
  desc "The pigeon application"
  homepage "https://github.com/prismaticbridge/pigeon"
  version "0.4.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/prismaticbridge/pigeon/releases/download/v0.4.5/pigeon-aarch64-apple-darwin.tar.xz"
      sha256 "5fc22185188cbb84a1c3fc198f748e34d8ad38180613cc68b5668978ac24d237"
    end
    if Hardware::CPU.intel?
      url "https://github.com/prismaticbridge/pigeon/releases/download/v0.4.5/pigeon-x86_64-apple-darwin.tar.xz"
      sha256 "981102dfea629c4f9e519e11e039ea7d739e9bff1f97ca089fae4e38049dc7cf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/prismaticbridge/pigeon/releases/download/v0.4.5/pigeon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3ea5f06185eb90bf85d21fc422da7fd3fae371bdceeeb1ecbd75feb86b444312"
    end
    if Hardware::CPU.intel?
      url "https://github.com/prismaticbridge/pigeon/releases/download/v0.4.5/pigeon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c9ba65b4aa0bdc9a06b2abfc1ae6804077e5d7a4a01c71f399093fba270b0c56"
    end
  end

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
      bin.install "pigeon", "server"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "pigeon", "server"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "pigeon", "server"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "pigeon", "server"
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
