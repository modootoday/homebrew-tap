class ArksAT1 < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "1.3.15"
  license any_of: ["Apache-2.0", "MIT"]

  keg_only :versioned_formula

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.15/arks-aarch64-apple-darwin.tar.gz"
      sha256 "88e631c7d69d12c38b18abd77fe324d662b2e10ac56331ef7ef35d0edab5386e"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.15/arks-x86_64-apple-darwin.tar.gz"
      sha256 "64a5c4eaefef66d6b1facd0223bf4cdf8dfeb4983082aff6480b7b6719728ee3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.15/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9081d157ae8e32dd189e666112fd2aa140c980a6c03947728c55dcf0671b9958"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.15/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31ce3e617a5ea9aaec2610d116a5499583ef1a69ef5c41a4fb24d351ef6c793e"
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
