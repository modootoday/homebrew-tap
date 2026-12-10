class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "2.2.2"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.2.2/arks-aarch64-apple-darwin.tar.gz"
      sha256 "417a2babddb6158244fa91d367a5fa53a229a60ea3ee139c26469275e285fe2a"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.2.2/arks-x86_64-apple-darwin.tar.gz"
      sha256 "b1824a025ad61525aace5c9e9607efd168ad2e6f3745145c976d2a1e7fb8fc6e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.2.2/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83d0e04ae07623848ece8e6825d4f9ed98b7e5acd4e8edf35d7d8fd982891ce9"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.2.2/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d17fa83fa6fa818ce023bb39b9e52bbc0c32cf356fbcbb55ec66d6130a88e57"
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
