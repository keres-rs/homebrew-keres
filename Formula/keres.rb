class Keres < Formula
  desc "Encrypted single-file and vault storage"
  homepage "https://github.com/Keres-rs/keres"
  version "0.8.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Keres-rs/keres/releases/download/v0.8.1/keres-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "1920c1ec89bd4bf70f2c9def3b501cd1e65faa3db808a5bf5003d56770c68140"
    end

    on_intel do
      url "https://github.com/Keres-rs/keres/releases/download/v0.8.1/keres-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "d215095f5e66c1970cca4a18c40fa6d60c5d711ba7eafb0fc954f427efa40bce"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Keres-rs/keres/releases/download/v0.8.1/keres-v0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea8ff2c08bc9b90a4042a8d5fe83bbb158c2d3512b89c5881381db82bdf9b75f"
    end
  end

  def install
    bin.install "keres"
  end

  test do
    system "#{bin}/keres", "--version"
  end
end
