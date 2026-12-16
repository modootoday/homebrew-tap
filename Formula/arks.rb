class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "2.2.4"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.2.4/arks-aarch64-apple-darwin.tar.gz"
      sha256 "b4b16220dd658cb6ed2d933e6ca4ad641a7998e5ba1624b698e7aef1d6b1105b"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.2.4/arks-x86_64-apple-darwin.tar.gz"
      sha256 "404e1b50a228be7e00437bd42e578b306048b79f17e29ed84ee8e153d12aece0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.2.4/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3bbba91bfe332e6e1380b99a69ffcce85b674626c501347bd7034ed3042be5d1"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.2.4/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "58d4786f94f6a386f255ef5b218f24b1c1ff8707feed4075e967e8f400819b30"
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
