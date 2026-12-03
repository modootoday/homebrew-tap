class ArksAT1 < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "1.3.13"
  license any_of: ["Apache-2.0", "MIT"]

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.13/arks-aarch64-apple-darwin.tar.gz"
      sha256 "6da9c8d891f607c595d1efc6842a885812b6775db1013e95bea8f54eee2be07f"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.13/arks-x86_64-apple-darwin.tar.gz"
      sha256 "004825886abad389ac3b8bcb55ad03f6231c8b2e5e6fb97aabd633639592f264"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.13/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dffedf9e857b6418dc74d07e3656c5af486794370433d35faa659c9b6c464ce6"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.13/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f26423c8e0dce5a0de8885eed3af4abfe0985d2f9f386373119d985557c14347"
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
