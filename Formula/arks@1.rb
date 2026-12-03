class ArksAT1 < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "1.3.12"
  license any_of: ["Apache-2.0", "MIT"]

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.12/arks-aarch64-apple-darwin.tar.gz"
      sha256 "15dc62b8c01e5e67f8372a4d6e1fbd076b27096ab9542654b352f63162ff4db5"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.12/arks-x86_64-apple-darwin.tar.gz"
      sha256 "b60a4f5bfc36dd43d5ba6e8112d70d46a2b115e43bf51b5b7ccfa01890ca9ce6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.12/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f3c75cb2f046200e163f62668894148d043130e2e8b4de06c8547f06b4e39ca"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.12/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e15f9284feb773c65bc9df744ba49ba98dc9b42ad5738d3d1a3cbfcb1d8ce95"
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
