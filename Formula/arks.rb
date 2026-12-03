class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "1.3.10"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.10/arks-aarch64-apple-darwin.tar.gz"
      sha256 "8c74f8cc1a3ab065472d2b60208f86b16f3f0ca871e22e285d3d3daa87c68e6a"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.10/arks-x86_64-apple-darwin.tar.gz"
      sha256 "f1e7aba0a4117c9e4c4790f520c6c438cd75a0bb984c829b8ccf4541f9afb295"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.10/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb07fa1943f98d70a284d020ef6d477afa335f79f66f4498aa3ac443d2fe98a8"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.10/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67b4507d6464bcaf8967c1c4257643bad847e0bbe9d21de8cd4a2515e96a9fa1"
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
