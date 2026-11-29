class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://modootoday.github.io/arks/"
  version "1.0.0"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.0.0/arks-aarch64-apple-darwin.tar.gz"
      sha256 "c522b684f091069efd3f8b944c72bf48c9dd42b920f38ddfb93794d906fc2ec4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.0.0/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7c7977021651d83d85a8c17ecdb5ec2857b1cf16c83686c5115e382ae9dc2f5a"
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
