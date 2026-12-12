class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "2.2.3"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.2.3/arks-aarch64-apple-darwin.tar.gz"
      sha256 "2e4e7d6df4c12c4612cfdc2bf03aaea67237ba8c72e2de2604e37578a56fab23"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.2.3/arks-x86_64-apple-darwin.tar.gz"
      sha256 "e127612cb10a265b6234bff7d362a52daf87ebaf19120fcd75b5845c64443654"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.2.3/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "122a990ed96ec6d6ea8032ec64ea092d53422262f007aded3ddba70ec084d9e9"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.2.3/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47d7c512d164c6b39a2081f0924a561876267853356242035b1f576d624d0651"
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
