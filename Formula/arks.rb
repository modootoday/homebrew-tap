class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "1.3.4"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.4/arks-aarch64-apple-darwin.tar.gz"
      sha256 "a7057cbcc10f4e0c0f67065267e4eeb9ecde8be400d70a9c8c0ab2c2adc8daaf"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.4/arks-x86_64-apple-darwin.tar.gz"
      sha256 "3db59638449b9180190d04ee49fbb433394c1e584e40dc6d1279c5b9647132d6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.4/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2df547503de2f5e2a11c0440de315af8ad6eabfecf79a39d75aa27538046bdb4"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.4/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1a949848e1b69bf9c1f7de00daf579cd7e378aeb98382848762e43cbd770328"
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
