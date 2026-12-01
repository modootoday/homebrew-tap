class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "1.3.6"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.6/arks-aarch64-apple-darwin.tar.gz"
      sha256 "438c97e4dfacc61ff9dfe2e620fa244d8a3b2d75659b5c05a834bf68482e6594"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.6/arks-x86_64-apple-darwin.tar.gz"
      sha256 "872c8593349fe9a9c749492e66536bbfd14997d37d88c921eae670e1a6717311"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.6/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "61ff32593a0815dfbc520f32114345be4130d120197f44eaea71de27ca396e49"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.6/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "395448c8d5bb2db0e42c02ad8c8262b9846ecdf975414b92b4b876904bc02487"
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
