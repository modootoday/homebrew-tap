class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "2.2.0"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.2.0/arks-aarch64-apple-darwin.tar.gz"
      sha256 "66f03f0264cc2301d432c2a8ffc98ad7e4905a8b0d618fe39917a3d3044fb5ca"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.2.0/arks-x86_64-apple-darwin.tar.gz"
      sha256 "1824b1163ca77ec831e4725c3890cde18acb8c076abf2cf69840891063f3963d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.2.0/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79ed78c4788ee1a696ed7fa3890375c48008133cf5d378734ddfb0662bec9770"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.2.0/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "84a7e546b87d623bd6857a2d04361b4acf82a72f78381d01d097d765fde7098e"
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
