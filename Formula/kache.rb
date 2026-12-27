class Kache < Formula
  desc "Content-addressed zero-copy build cache for Rust, C/C++ and more"
  homepage "https://github.com/kunobi-ninja/kache"

  on_macos do
    on_arm do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.6.1/kache-aarch64-apple-darwin.tar.gz"
      sha256 "4c5aa2cd45593a492ac9c31dcd671285e67861dab977b274daef8b392abca9da"
    end
    on_intel do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.6.1/kache-x86_64-apple-darwin.tar.gz"
      sha256 "b4271f86d6551b25a62334e5ba866649919864959881914ec6a76e837fe00314"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.6.1/kache-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7ca3eb864b2ae61a72d4ee1067c512002d77380300b14360d3bd8b942a9e63bd"
    end
    on_intel do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.6.1/kache-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3a7632357b7eaa6f470bd6ed157cab92be81681c56999d5a966d721c390a9e03"
    end
  end

  def install
    bin.install "kache"
    bin.install "kache-engine" if (buildpath/"kache-engine").exist?
    bin.install "kache-clang-cl" if (buildpath/"kache-clang-cl").exist?
    bin.install "kache-cl" if (buildpath/"kache-cl").exist?
  end

  test do
    system bin/"kache", "--version"
  end
end
