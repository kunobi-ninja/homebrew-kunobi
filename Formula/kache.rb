class Kache < Formula
  desc "Content-addressed zero-copy build cache for Rust, C/C++ and more"
  homepage "https://github.com/kunobi-ninja/kache"

  on_macos do
    on_arm do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.5.0/kache-aarch64-apple-darwin.tar.gz"
      sha256 "7dd1919c113afeb84a09aeb79de14f79b6ed60139da304872d2857a3fd92ed97"
    end
    on_intel do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.5.0/kache-x86_64-apple-darwin.tar.gz"
      sha256 "fbb1111b16fab93fd841717b0d0dbd0bdcab0f6bb3944edba613f51a81e0a928"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.5.0/kache-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c785a59884b10ce3d5f0468f697456effc70e2657bcad615933ddcbf508c65c0"
    end
    on_intel do
      url "https://github.com/kunobi-ninja/kache/releases/download/v2.5.0/kache-x86_64-unknown-linux-musl.tar.gz"
      sha256 "483ddab1e0453cdf2c28285383e4ca16551fcd58ac6faed88c112edc44d3dca3"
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
