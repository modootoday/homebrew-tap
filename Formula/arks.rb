class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://modootoday.github.io/arks/"
  version "1.2.0"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.2.0/arks-aarch64-apple-darwin.tar.gz"
      sha256 "3fa4b2b135f12a80b213d21fed3b6ae30e3d49077f8f32c9822d881713539dc8"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.2.0/arks-x86_64-apple-darwin.tar.gz"
      sha256 "0762601d67d039efe1498530a9780d1fd5aa5c958a14b3831e3305d9b24879e0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.2.0/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8acc614a255c98088505b49116b8fb2bf561c604fe9e29bd998c47faf6e73cee"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.2.0/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "313bf911ec8b23c33bbe631c3ee6fcf86b74223b6cf293287435c3f285ce2cee"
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
