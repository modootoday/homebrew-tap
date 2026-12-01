class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "1.3.5"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.5/arks-aarch64-apple-darwin.tar.gz"
      sha256 "f9b5a7c551a40cb2944ee063f855954c316bdd66402ea032e9372af5c14f7330"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.5/arks-x86_64-apple-darwin.tar.gz"
      sha256 "a8d02f56b8d412a3c531af30725e715907d72347b835f16bc9f2fa0515f82312"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.5/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "781525f5f9bd31747e4452a7c4c547009e35ee7ad427ad340b34b62d7ad5c856"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.5/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6f0efad8222669c872b82a0e8c4f1feeb03311b1767c3b726092292852347c92"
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
