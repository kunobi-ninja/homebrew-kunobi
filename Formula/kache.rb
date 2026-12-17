class Kache < Formula
  desc "Content-addressed zero-copy build cache for Rust, C/C++ and more"
  homepage "https://github.com/kunobi-ninja/kache"

  on_macos do
    on_arm do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.5.1/kache-aarch64-apple-darwin.tar.gz"
      sha256 "012c57eb31c29f6ee29d575bf70a8fd5b27dce86a0c89447a40619b1c517a809"
    end
    on_intel do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.5.1/kache-x86_64-apple-darwin.tar.gz"
      sha256 "dcf87ab0ccaeba1402cac9b371c221ee507ec4e0eaab9399c42453a178fb8c8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.5.1/kache-aarch64-unknown-linux-musl.tar.gz"
      sha256 "183f6c69006fe37741bd0c2deb56747815349f7760695262dbca71b1bb83de93"
    end
    on_intel do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.5.1/kache-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af8c4f205bde66cf650efd35d9d912f9d631e3a19cbe410850600186cb9d00f1"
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
