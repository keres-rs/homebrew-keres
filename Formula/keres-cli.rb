class KeresCli < Formula
  desc "Command-line client for Keres encrypted storage"
  homepage "https://github.com/Keres-rs/keres"
  version "0.8.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Keres-rs/keres/releases/download/v0.8.2/keres-cli-v0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "07c2fdee957fcb43eb1eb94a641cc6897f3a6328fcf7b6895b1723a2f4dc808d"
    end

    on_intel do
      url "https://github.com/Keres-rs/keres/releases/download/v0.8.2/keres-cli-v0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "b1d8da3dfd221cdd9305d62aeebd16a4a7287a8c9719a3cbd773b14e8b6afb30"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Keres-rs/keres/releases/download/v0.8.2/keres-cli-v0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2cd1cd6ecf187195853e8bdbc2023779555025da06ba8cc9295b4b786da06ce"
    end
  end

  def install
    bin.install "keres"
  end

  test do
    system "#{bin}/keres", "--version"
  end
end
