class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "1.3.3"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.3/arks-aarch64-apple-darwin.tar.gz"
      sha256 "a91869492f97b9bc94f99a4bfd75eb786e2e4e0c65bcf519c490137fa9524c59"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.3/arks-x86_64-apple-darwin.tar.gz"
      sha256 "499794e61620a1b8e39524577a439f7bc9934bf61c9950f0bac7fa8a8d0e48ca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.3/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "482952a92e4368ffb1cf83be79bc9b499be2aafb7e3a6476eabc5d76aee3cc62"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.3/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c7c7425334ebf3d7e1a47adc1d80d7c1b95be38bc5046f98869115062092171"
    end
  end

  def install
    bin.install "arks"
    doc.install "README.md", "LICENSE", "LICENSE-APACHE", "LICENSE-MIT"
  end

  test do
    assert_match "arks version #{version}", shell_output("#{bin}/arks --version")
  end
end
