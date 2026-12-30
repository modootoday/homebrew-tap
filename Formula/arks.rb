class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "2.2.5"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.2.5/arks-aarch64-apple-darwin.tar.gz"
      sha256 "99299ade7ed409e2235b86d63c663e71502a8dab4493da2e758fcfbcf342ca30"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.2.5/arks-x86_64-apple-darwin.tar.gz"
      sha256 "974d65e3d68c22733b11e4711bbbfbc692a1839eb78a7121176f5ec1cc37a2b7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.2.5/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa4587c70d3f474eba03813a60df336de512006f4272c9892c76fccf4cf2affc"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.2.5/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b8db9c583cd0af083652f4ef2a531dd0edc9cfc00eaeb495e6c714c841ac851f"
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
