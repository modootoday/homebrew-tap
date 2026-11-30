class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "1.3.0"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.0/arks-aarch64-apple-darwin.tar.gz"
      sha256 "51b9eac5026a0e7ae7c30f1c7048a8dc3da25822ee047acbbc91156205e9a27f"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.0/arks-x86_64-apple-darwin.tar.gz"
      sha256 "d2cd3fe92543b71fa46a14e6eb1a10d3dcc08d7ca9db3aa2a1ce9035d293eb5e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.0/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4881cb93a78b00202ae89b968124d89361f92a9ac4df809322896196afc68d62"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.0/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "db209e431c900f034d904993645111c0bd5bb6a89583d0dca7f82849b6c7b479"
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
