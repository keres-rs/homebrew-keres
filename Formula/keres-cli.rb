class KeresCli < Formula
  desc "Command-line client for Keres encrypted storage"
  homepage "https://github.com/Keres-rs/keres"
  version "0.8.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Keres-rs/keres/releases/download/v0.8.3/keres-cli-v0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "4602c8147523fc9b942ffefa89c0d6517f3374890273ce79c0751297a3a83c7a"
    end

    on_intel do
      url "https://github.com/Keres-rs/keres/releases/download/v0.8.3/keres-cli-v0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "0f4a91b9f1e3ed59cbd6294cb436d208e421082ffb2938241d2aaaf3bb2cb7fa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Keres-rs/keres/releases/download/v0.8.3/keres-cli-v0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d5fd76f3ac6feb2ef902c8d3c6d549e0f66984a3ca9da578c30687eb51c7373b"
    end
  end

  def install
    bin.install "keres"
  end

  test do
    system "#{bin}/keres", "--version"
  end
end
