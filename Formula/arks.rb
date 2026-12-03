class Arks < Formula
  desc "Native Rust Git-compatible revision CLI, daemon, forge client, and self-hosted server"
  homepage "https://arks.build/"
  version "2.0.0"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.0.0/arks-aarch64-apple-darwin.tar.gz"
      sha256 "42c21ec7e523cb697ed8c7eed2bb1fd62ca954af441a608545eee0a78ada53f7"
    end
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.0.0/arks-x86_64-apple-darwin.tar.gz"
      sha256 "6f135aeb69c04c1d69a5e2d05b06bd9b58fcd8ec0ec4b0bb4689737a3816b64d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/arks/releases/download/v2.0.0/arks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a1588a331b104ac7ddf6c0aeadbb3a81ba09ee8673ee7d92718023254c02d6a"
    end
    on_arm do
      url "https://github.com/modootoday/arks/releases/download/v2.0.0/arks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de8e289d03cfc91987e546f1c5362f1211b975f65e6159f83b519c619e2ecd81"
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
