class Kache < Formula
  desc "Content-addressed zero-copy build cache for Rust, C/C++ and more"
  homepage "https://github.com/kunobi-ninja/kache"

  on_macos do
    on_arm do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.6.0/kache-aarch64-apple-darwin.tar.gz"
      sha256 "19aaff0c47a40168ca41e633975be12f4b19e8df1dac288d7c787094f82d1f4f"
    end
    on_intel do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.6.0/kache-x86_64-apple-darwin.tar.gz"
      sha256 "77d0ec57093c79df1ae6401455e96a37f896d8bd6dbdeae361d75d04553f9eb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.6.0/kache-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e7e27f5fedf0370003ea36f1c18b5493d58f0802830026a6d818fd2748cf7f0"
    end
    on_intel do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.6.0/kache-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8777f1ed84f04a5951e1d556599e5ab5fbd25ce7f547e324a9392b7c82db958f"
    end
  end

  def install
    bin.install "kache"
    bin.install "kache-engine" if (buildpath/"kache-engine").exist?
    bin.install "kache-clang-cl" if (buildpath/"kache-clang-cl").exist?
    bin.install "kache-cl" if (buildpath/"kache-cl").exist?
  end

  def caveats
    <<~EOS
      To configure Kache without installing its native daemon service:
        #{opt_bin}/kache init --no-service

      To start the Homebrew-managed daemon:
        brew services start #{name}
    EOS
  end

  service do
    run [opt_bin/"kache", "daemon", "run"]
    keep_alive true
    restart_delay 5
  end

  test do
    system bin/"kache", "--version"
  end
end
