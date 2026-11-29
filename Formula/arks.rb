class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://modootoday.github.io/arks/"
  version "1.1.0"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.1.0/arks-aarch64-apple-darwin.tar.gz"
      sha256 "9289537321331425a659ecc17584946a69f5e98d94a2de0ee1269f7cdf6c7d5b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.1.0/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be750b9eed29d51e6e701cb643e09bdbacb37a45520fc5cfa1723370c1017212"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.1.0/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "306d91cff33af4ca3c67a7b1c2f298cefaee0c7fa9317660f4255b2c0ac4c112"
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
