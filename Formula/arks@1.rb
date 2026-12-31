class ArksAT1 < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "1.3.16"
  license any_of: ["Apache-2.0", "MIT"]

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.16/arks-aarch64-apple-darwin.tar.gz"
      sha256 "aa107dc84b966cba34ea7b0a47cc4125a58a8f8bb0046790a6b9e300ddc62052"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.16/arks-x86_64-apple-darwin.tar.gz"
      sha256 "1c4ded46730622e28d0320e2e752796c52b0ccf09867bcaa54eacb8f84e3c167"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.16/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "621afdfb5c1063c5105c7dafb3b4505f47c637c61127cf526268e1c9c2249dd5"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.16/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e24af78cff6628596d582dc243a4cf534f05ae112652780d5c081aef10cf9126"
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
