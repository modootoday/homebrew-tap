class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "2.0.2"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.0.2/arks-aarch64-apple-darwin.tar.gz"
      sha256 "53ad868918f1647e5c493c7b48bd7c25d5fe0052562ae26bde982bc96adaa621"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.0.2/arks-x86_64-apple-darwin.tar.gz"
      sha256 "1b4f9019e8cde0ff97b367eace421ab337cb1890072ad2fbafa245f7500e1b4b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.0.2/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b92eb9b5ab7164c6f4d2e93001f585b2b09c6912b528e86a133429cac1add34e"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.0.2/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9b0f9d7d2d0c92c37d7c7c57017c6cc8d9ab42e796d10e2f5ea745ea7fd7b424"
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
