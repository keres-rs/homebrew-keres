class KeresCli < Formula
  desc "Command-line client for Keres encrypted storage"
  homepage "https://github.com/Keres-rs/keres"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Keres-rs/keres/releases/download/v0.9.0/keres-cli-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "4ed0c122b361f393f20e7e8796dd9c1a507c24aeb5f53e21238907492b356617"
    end

    on_intel do
      url "https://github.com/Keres-rs/keres/releases/download/v0.9.0/keres-cli-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "87a74a3c5ce2ba7008e7e3e5bcb72080441f4ed3e1a85dff4bbfc58bf6e8baf0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Keres-rs/keres/releases/download/v0.9.0/keres-cli-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ff543a2399a31ee1b567b4a9629274933deb3e3e7caddece2de36a1f7555682"
    end
  end

  def install
    bin.install "keres"
  end

  test do
    system "#{bin}/keres", "--version"
  end
end
