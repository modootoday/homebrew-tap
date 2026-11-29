class Specfold < Formula
  desc "Repository design, planning, and maintenance CLI for humans and AI agents"
  homepage "https://specfold.build"
  version "0.11.0"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/modootoday/specfold/releases/download/v0.11.0/specfold-aarch64-apple-darwin.tar.gz"
      sha256 "113dfb05e227baaf2a4152294e997b13a32439212b8658535c0a236cd21a010f"
    end
    on_intel do
      url "https://github.com/modootoday/specfold/releases/download/v0.11.0/specfold-x86_64-apple-darwin.tar.gz"
      sha256 "dbac4e67781d6607250b1603a49d97e139220775adcf27592ff6f089e9a66ba5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/modootoday/specfold/releases/download/v0.11.0/specfold-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92dfeb09cfa4835add61a3a8dcddc51fd1df5df4dc430dca8de4e798c8113607"
    end
    on_arm do
      url "https://github.com/modootoday/specfold/releases/download/v0.11.0/specfold-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1734096b69f8eb2302251ffb2951bbfd722e8346b2b3018391bbdabc97ef45bf"
    end
  end

  def install
    bin.install "spec"
    bin.install "specfold"
    doc.install "README.md", "LICENSE-APACHE", "LICENSE-MIT"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/spec --version")
    assert_match version.to_s, shell_output("#{bin}/specfold --version")
  end
end
