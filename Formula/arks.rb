class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "1.3.1"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.1/arks-aarch64-apple-darwin.tar.gz"
      sha256 "bfef564f5c94c0882ebcbe201492e1b9126c3c1ffecc9d520859ab21edfa5033"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.1/arks-x86_64-apple-darwin.tar.gz"
      sha256 "cc93de4442f354b24451313ef67bdb7b5b26b556945e9d2a47609d8bfb87bb6e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.1/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39c6030b2550aabce425bf290e292569fb3f752a00f44d6ddd5215e3353a8dbb"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.1/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c49d6a09a812fe76fca8f732d206b49a98c91e78411c71a7718420d88fd0eb5d"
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
