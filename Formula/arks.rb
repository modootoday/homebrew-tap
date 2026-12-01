class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "1.3.2"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.2/arks-aarch64-apple-darwin.tar.gz"
      sha256 "8d4b868d548fee1a9651f921b41f968cae6d59c067f676a4901c2fdf21d7062f"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.2/arks-x86_64-apple-darwin.tar.gz"
      sha256 "fc0bad2292e0ccc5f78c976921617fca64b0937e73ff01dab4d44d7082cfa52b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v1.3.2/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34dbbe51c4b34d0485fdd4176b15c61dff822ee0487060b28081505ccf89e9e5"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v1.3.2/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b1eead434d64392e8d326cc7c982a328c9e3e49587999cbb01931588dcde9fda"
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
